#include "calculatorengine.h"

CalculatorEngine::CalculatorEngine(QObject *parent)
    : QObject{parent}
{}

QString CalculatorEngine::displayText() const
{
    return m_expression;
}

QString CalculatorEngine::displayPreviousExpression() const
{
    return m_previousExpression;
}

void CalculatorEngine::input(const QString &value)
{
    if(value == "C" && !m_expression.isEmpty())
        handleClear();
    else if(value == "(")
        handleParenthesis(value);
    else if(isOperator(value))
        handleOperator(value);
    else if(value.back().isDigit())
        handleDigit(value);
    else if(value == ".")
        handlePoint();
    else if(value == "±")
        handleSignToggle();
    else if(value == "%")
        handlePercent();

    emit displayTextChanged();
}

bool CalculatorEngine::isOperator(const QString &value) const
{
    if(value == "+" || value == "-" || value == "x" || value == "÷")
        return true;

    return false;
}

void CalculatorEngine::handleClear()
{
    if(!m_expression.isEmpty() && m_expression.back() == '(' && m_openParentheses > 0)
        --m_openParentheses;
    else if(!m_expression.isEmpty() && m_expression.back() == ')')
        ++m_openParentheses;

    m_expression.chop(1);

    if(!m_expression.isEmpty())
        m_lastTokenWasOperator = isOperator(QString(m_expression.back()))? true : false;
    else if(m_expression.isEmpty())
    {
        m_lastTokenWasOperator = false;
        m_openParentheses = 0;
    }
}

void CalculatorEngine::handleOperator(const QString &value)
{
    if(m_expression.isEmpty() && value == "-")
        m_expression += "-";
    else if(m_expression.size() >= 2 && m_expression.right(2) == "(-")
    {
        return;
    }
    else if(m_lastTokenWasOperator && !m_expression.isEmpty())
    {
        m_expression.chop(1);
        m_expression += value;
    }
    else if(value == "÷" && m_expression.isEmpty())
        m_expression += "1÷";
    else if(value == "x" && m_expression.isEmpty())
        m_expression += "1x";
    else if(value == "-" && !m_expression.isEmpty() && m_expression.endsWith('('))
        m_expression += "-";
    else if(!m_expression.isEmpty() && m_expression.endsWith('('))
        return;
    else
        m_expression += value;

    m_lastTokenWasOperator = true;
}

void CalculatorEngine::handleDigit(const QString &value)
{
    m_expression += value;
    m_lastTokenWasOperator = false;
}

void CalculatorEngine::handlePoint()
{
    int i = m_expression.size()-1;

    while (i >= 0 && (m_expression[i].isDigit() || m_expression[i] == '.'))
    {
        --i;
    }

    QString currentNumber = m_expression.mid(i + 1);

    if(!currentNumber.contains('.'))
    {
        if(currentNumber.isEmpty())
        {
            m_expression += "0.";
        }
        else
        {
            m_expression += ".";
        }
        m_lastTokenWasOperator = false;
    }
}

void CalculatorEngine::handleSignToggle()
{
    int i = m_expression.size()-1;

    while (i >= 0 && (m_expression[i].isDigit() || m_expression[i] == '.'))
    {
        --i;
    }

    QString currentNumber = m_expression.mid(i + 1);

    if(currentNumber.isEmpty())
        return;

    QChar prevChar = (i >= 0)? m_expression[i] : QChar();

    if(currentNumber.startsWith("-") && (prevChar.isNull() || prevChar == '(' || prevChar == '+'
                                          || prevChar == 'x' || prevChar == u'÷'
                                          || prevChar == '%'))
    {
        m_expression.remove(i+1, 1);
    }
    else if(!currentNumber.startsWith("-") && (prevChar.isNull() || prevChar == '(' || prevChar == '+'
                                                || prevChar == 'x' || prevChar == u'÷'
                                                || prevChar == '%'))
    {
        m_expression.insert(i+1, "-");
    }
}

void CalculatorEngine::handlePercent()
{
    int i = m_expression.size()-1;

    while (i >= 0 && (m_expression[i].isDigit() || m_expression[i] == '.'))
    {
        --i;
    }

    QString currentNumber = m_expression.mid(i + 1);

    if(currentNumber.isEmpty())
        return;

    if(!m_expression.isEmpty() && (m_expression.back().isDigit() || m_expression.back() == ')')
        && !currentNumber.contains('%'))
    {
        m_expression+= "%";
    }
}

QString CalculatorEngine::evaluate(const QString &expression)
{
    if(expression.isEmpty())
        return "0";

    QStringList tokens = tokenize(expression);
    if(tokens.isEmpty())
        return "Error";

    QStringList postfix = infixToPostfix(tokens);
    if(postfix.isEmpty())
        return "Error";

    return evaluatePostfix(postfix);
}

void CalculatorEngine::calculate()
{
    m_previousExpression = m_expression;
    m_expression = evaluate(m_expression);
    emit displayTextChanged();
}

void CalculatorEngine::handleParenthesis(const QString &value)
{
    if(m_openParentheses > 0 && !m_lastTokenWasOperator && !m_expression.endsWith("("))
    {
        m_expression += ")";
        --m_openParentheses;
        m_lastTokenWasOperator = false;
    }
    else
    {
        if(!m_expression.isEmpty() && (m_expression.back().isDigit() || m_expression.endsWith(")")))
        {
            m_expression += "x(";

        }
        else
        {
            m_expression += "(";
        }

        ++m_openParentheses;
        m_lastTokenWasOperator = false;
    }
}

QStringList CalculatorEngine::tokenize(const QString &value)
{
    QStringList tokens;
    QString number;
    QChar c;

    for(int i = 0; i < value.size(); ++i)
    {
        c = value[i];

        if(c.isDigit() || c == '.')
            number += c;
        else if(c == '-' && (i == 0 || value[i-1] == '('))
        {
            number += c;
        }
        else
        {
            if(!number.isEmpty())
            {
                tokens.push_back(number);
                number.clear();
            }

            if(c == '+' || c == '-' || c == 'x' || c == u'÷' || c == '(' || c == ')' || c == '%')
            {
                tokens.push_back(QString(c));
            }
        }
    }

    if(!number.isEmpty())
        tokens.push_back(number);

    return tokens;
}

QStringList CalculatorEngine::infixToPostfix(const QStringList &tokens)
{
    QStringList output;
    QStringList opStack;

    auto precedence = [](const QString &op)
    {
        if(op == "+" || op == "-") return 1;
        if(op == "x" || op == u"÷") return 2;
        return 0;
    };

    for(const QString &token : tokens)
    {
        if(token[0].isDigit() || (token[0] == '-' && token.size() > 1))
            output.push_back(token);

        else if(token == "+" || token == "-" || token == "x" || token == u"÷")
        {
            while(!opStack.isEmpty() && precedence(opStack.last()) >= precedence(token))
            {
                output.push_back(opStack.last());
                opStack.removeLast();
            }
            opStack.push_back(token);
        }
        else if(token == "(")
            opStack.push_back(token);

        else if(token == ")")
        {
            while(!opStack.isEmpty() && opStack.last() != "(")
            {
                output.push_back(opStack.last());
                opStack.pop_back();
            }
            if(!opStack.isEmpty() && opStack.last() == "(")
                opStack.pop_back();
        }
        else if(token == "%")
            output.push_back(token);
    }

    while(!opStack.isEmpty())
    {
        output.push_back(opStack.last());
        opStack.pop_back();
    }

    return output;
}

QString CalculatorEngine::evaluatePostfix(const QStringList &postfix)
{
    QList<cpp_dec_float_50> stack;

    for(const QString &token : postfix)
    {
        if(token[0].isDigit() || (token[0] == '-' && token.size() > 1))
            stack.push_back(cpp_dec_float_50(token.toStdString()));

        else if(token == '%')
        {
            if(stack.isEmpty())
                return "Error";

            auto value = stack.last();
            stack.pop_back();

            value /= 100;
            stack.push_back(value);
        }

        else
        {
            if(stack.size() < 2)
                return "Error";

            auto right = stack.last();
            stack.pop_back();

            auto left = stack.last();
            stack.pop_back();

            cpp_dec_float_50 result;

            if(token == "+")
                result = left + right;
            else if(token == "-")
                result = left - right;
            else if(token == "x")
                result = left * right;
            else if(token == u"÷")
            {
                if(right == 0)
                    return "Division by zero";
                result = left / right;
            }
            stack.push_back(result);
        }
    }

    if(stack.size() != 1)
        return "Error";

    return QString::fromStdString(stack.last().convert_to<std::string>());
}

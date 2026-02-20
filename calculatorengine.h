#ifndef CALCULATORENGINE_H
#define CALCULATORENGINE_H

#include <QObject>

#include <boost/multiprecision/cpp_dec_float.hpp>

using boost::multiprecision::cpp_dec_float_50;

class CalculatorEngine : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString displayText READ displayText NOTIFY displayTextChanged)
    Q_PROPERTY(QString displayPreviousExpression READ displayPreviousExpression NOTIFY displayTextChanged)

public:
    explicit CalculatorEngine(QObject *parent = nullptr);

    QString displayText() const;
    QString displayPreviousExpression() const;

    Q_INVOKABLE void input(const QString &value);

    Q_INVOKABLE QString evaluate(const QString &expression);

    Q_INVOKABLE void calculate();

signals:
    void displayTextChanged();

private:
    QString m_expression {""};
    QString m_previousExpression {""};

    int m_openParentheses {0};
    bool m_lastTokenWasOperator {false};

    bool isOperator(const QString &value) const;

    void handleClear();
    void handleOperator(const QString &value);
    void handleDigit(const QString &value);
    void handlePoint();
    void handleSignToggle();
    void handlePercent();
    void handleParenthesis (const QString &value);

    QStringList tokenize(const QString &value);
    QStringList infixToPostfix(const QStringList &tokens);

    QString evaluatePostfix(const QStringList &postfix);
};

#endif // CALCULATORENGINE_H

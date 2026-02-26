*** Settings ***
Library     RequestsLibrary
Library     Collections
Library     BuiltIn

*** Variables ***
${BASE_URL}    https://api.coingecko.com
${ENDPOINT}    /api/v3/coins/bitcoin

*** Test Cases ***
Verify Bitcoin API Response
    Create Session     crypto    ${BASE_URL}
    ${resp}=     GET On Session     crypto     ${ENDPOINT}

    Should Be Equal As Integers     ${resp.status_code}     200

    ${data}=     Set Variable     ${resp.json()}
    Log     ${data}

    ${market}=     Get From Dictionary     ${data}     market_data
    Log     ${market}

    # Price validation (USD / GBP / EUR)
    ${prices}=     Get From Dictionary     ${market}    current_price
    Dictionary Should Contain Key     ${prices}     usd
    Dictionary Should Contain Key     ${prices}     gbp
    Dictionary Should Contain Key     ${prices}     eur

    # Market cap & volume validation
    ${cap}=     Get From Dictionary     ${market}     market_cap
    ${vol}=     Get From Dictionary     ${market}     total_volume

    Dictionary Should Contain Key     ${cap}     usd
    Dictionary Should Contain Key     ${cap}     gbp
    Dictionary Should Contain Key     ${cap}     eur

    Dictionary Should Contain Key     ${vol}     usd
    Dictionary Should Contain Key     ${vol}     gbp
    Dictionary Should Contain Key     ${vol}     eur

    Should Be True     ${cap['usd']} > 0
    Should Be True     ${vol['usd']} > 0
    Should Be True     ${cap['gbp']} > 0
    Should Be True     ${vol['gbp']} > 0
    Should Be True     ${cap['eur']} > 0
    Should Be True     ${vol['eur']} > 0

    # 24h price change percentage validation
    Should Be True     ${market['price_change_percentage_24h']} > 0

    # Homepage link validation
    ${links}=     Get From Dictionary     ${data}     links
    ${homepage}=     Get From Dictionary     ${links}     homepage
    Should Not Be Empty     ${homepage}    [0]
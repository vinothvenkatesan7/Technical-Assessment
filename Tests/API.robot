*** Settings ***
Library     RequestsLibrary
Library     Collections
Library     BuiltIn

*** Variables ***
${BASE_URL}    https://api.coingecko.com
${ENDPOINT}    /api/v3/coins/bitcoin

*** Test Cases ***
Verify Bitcoin API Response
    #Send the GET request
    Create Session     crypto    ${BASE_URL}
    ${resp}=     GET On Session     crypto     ${ENDPOINT}

    Should Be Equal As Integers     ${resp.status_code}     200

    ${data}=     Set Variable     ${resp.json()}
    Log     ${data}

    ${market}=     Get From Dictionary     ${data}     market_data
    Log     ${market}

    # Verify the response contains
    ${prices}=     Get From Dictionary     ${market}    current_price
    Dictionary Should Contain Key     ${prices}     usd
    Dictionary Should Contain Key     ${prices}     gbp
    Dictionary Should Contain Key     ${prices}     eur

    # Each cryptocurrency has a  market cap, and total volume
    ${cap}=     Get From Dictionary     ${market}     market_cap
    ${vol}=     Get From Dictionary     ${market}     total_volume

    Dictionary Should Contain Key     ${cap}     usd
    Dictionary Should Contain Key     ${cap}     gbp
    Dictionary Should Contain Key     ${cap}     eur

    Dictionary Should Contain Key     ${vol}     usd
    Dictionary Should Contain Key     ${vol}     gbp
    Dictionary Should Contain Key     ${vol}     eur

     # The price change percentage over the last 24 hours
    ${change_24h}=    Get From Dictionary    ${market}    price_change_percentage_24h

    # Verify homepage URL is not empty
    ${links}=     Get From Dictionary     ${data}     links
    ${homepage}=     Get From Dictionary     ${links}     homepage
    Should Not Be Empty     ${homepage}    [0]
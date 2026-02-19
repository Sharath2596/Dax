Month Selector =
DATATABLE(
    "Month", STRING,
    {
        {"January"},
        {"February"},
        {"March"},
        {"April"},
        {"May"},
        {"June"},
        {"July"},
        {"August"},
        {"September"},
        {"October"},
        {"November"},
        {"December"}
    }
)


Selected Month Value =
VAR SelectedMonth = SELECTEDVALUE('Month Selector'[Month])
RETURN
SWITCH(
    SelectedMonth,
    "January", SUM('Marketwise_enq1'[January]),
    "February", SUM('Marketwise_enq1'[February]),
    "March", SUM('Marketwise_enq1'[March]),
    "April", SUM('Marketwise_enq1'[April]),
    "May", SUM('Marketwise_enq1'[May]),
    "June", SUM('Marketwise_enq1'[June]),
    "July", SUM('Marketwise_enq1'[July]),
    "August", SUM('Marketwise_enq1'[August]),
    "September", SUM('Marketwise_enq1'[September]),
    "October", SUM('Marketwise_enq1'[October]),
    "November", SUM('Marketwise_enq1'[November]),
    "December", SUM('Marketwise_enq1'[December])
)


Selected Month (Filtered Country) =
VAR SelectedMonth = SELECTEDVALUE('Month Selector'[Month])
RETURN
CALCULATE(
    SWITCH(
        SelectedMonth,
        "January", SUM('Marketwise_enq1'[January]),
        "February", SUM('Marketwise_enq1'[February]),
        "March", SUM('Marketwise_enq1'[March]),
        "April", SUM('Marketwise_enq1'[April]),
        "May", SUM('Marketwise_enq1'[May]),
        "June", SUM('Marketwise_enq1'[June]),
        "July", SUM('Marketwise_enq1'[July]),
        "August", SUM('Marketwise_enq1'[August]),
        "September", SUM('Marketwise_enq1'[September]),
        "October", SUM('Marketwise_enq1'[October]),
        "November", SUM('Marketwise_enq1'[November]),
        "December", SUM('Marketwise_enq1'[December])
    ),
    'Marketwise_enq1'[country] IN {"IN","AE","BH","NG"}
)


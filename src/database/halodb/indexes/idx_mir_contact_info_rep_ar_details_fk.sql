create index halodb.idx_mir_contact_info_rep_ar_details_fk on
    halodb.mir_contact_info_reporter (
        mir_contact_info_auth_rep_details_id
    );


-- sqlcl_snapshot {"hash":"458c385db7b811ab91cd89007e4a26d3093d79ae","type":"INDEX","name":"IDX_MIR_CONTACT_INFO_REP_AR_DETAILS_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_CONTACT_INFO_REP_AR_DETAILS_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_CONTACT_INFO_REPORTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_CONTACT_INFO_AUTH_REP_DETAILS_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
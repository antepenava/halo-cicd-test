create index halodb.idx_mir_contact_info_rep_other_rep_details_fk on
    halodb.mir_contact_info_reporter (
        mir_contact_info_other_rep_details_id
    );


-- sqlcl_snapshot {"hash":"3d136760874d4fd0d7e26146802bca912c1c611c","type":"INDEX","name":"IDX_MIR_CONTACT_INFO_REP_OTHER_REP_DETAILS_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_CONTACT_INFO_REP_OTHER_REP_DETAILS_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_CONTACT_INFO_REPORTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_CONTACT_INFO_OTHER_REP_DETAILS_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
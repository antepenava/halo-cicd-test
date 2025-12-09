create index halodb.idx_mir_contact_info_rep_mfr_rep_details_fk on
    halodb.mir_contact_info_reporter (
        mir_contact_info_mfr_rep_details_id
    );


-- sqlcl_snapshot {"hash":"a7c5358e01049382c9430619eb92e171136c6c36","type":"INDEX","name":"IDX_MIR_CONTACT_INFO_REP_MFR_REP_DETAILS_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_CONTACT_INFO_REP_MFR_REP_DETAILS_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_CONTACT_INFO_REPORTER</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_CONTACT_INFO_MFR_REP_DETAILS_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
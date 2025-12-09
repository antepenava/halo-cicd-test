create index halodb.idx_mir_admin_info_contact_info_auth_rep_fk on
    halodb.mir_admin_info (
        mir_contact_info_rep_ar_id
    );


-- sqlcl_snapshot {"hash":"8e7b1f53cfdee8de43e9d6cd974787cffc083d26","type":"INDEX","name":"IDX_MIR_ADMIN_INFO_CONTACT_INFO_AUTH_REP_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_ADMIN_INFO_CONTACT_INFO_AUTH_REP_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_ADMIN_INFO</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_CONTACT_INFO_REP_AR_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
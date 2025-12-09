create index halodb.idx_mir_admin_info_contact_info_mfr_rep_fk on
    halodb.mir_admin_info (
        mir_contact_info_rep_mfr_id
    );


-- sqlcl_snapshot {"hash":"a6b0d0dd1a8fa0663cadbaf2f36c7ad05890a97f","type":"INDEX","name":"IDX_MIR_ADMIN_INFO_CONTACT_INFO_MFR_REP_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_ADMIN_INFO_CONTACT_INFO_MFR_REP_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_ADMIN_INFO</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_CONTACT_INFO_REP_MFR_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
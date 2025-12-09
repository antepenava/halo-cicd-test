create index halodb.idx_mir_admin_info_contact_info_other_rep_fk on
    halodb.mir_admin_info (
        mir_contact_info_rep_other_id
    );


-- sqlcl_snapshot {"hash":"e733a6b4a238a3062518a32a7238012ec4b070b4","type":"INDEX","name":"IDX_MIR_ADMIN_INFO_CONTACT_INFO_OTHER_REP_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_ADMIN_INFO_CONTACT_INFO_OTHER_REP_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_ADMIN_INFO</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_CONTACT_INFO_REP_OTHER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
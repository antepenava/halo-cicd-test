create index halodb.idx_adr_other_case_identifier_ak on
    halodb.gom_e2br3_c_1_9_1_r (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"8632ab34458d897e771f01379cd36dc02dad9f64","type":"INDEX","name":"IDX_ADR_OTHER_CASE_IDENTIFIER_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_OTHER_CASE_IDENTIFIER_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_C_1_9_1_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
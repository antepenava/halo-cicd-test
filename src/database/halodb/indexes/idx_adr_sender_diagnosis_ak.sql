create index halodb.idx_adr_sender_diagnosis_ak on
    halodb.gom_e2br3_h_3_r (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"745a039787d4f31030a90e7c5054f349d00f1ae4","type":"INDEX","name":"IDX_ADR_SENDER_DIAGNOSIS_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_SENDER_DIAGNOSIS_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_H_3_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
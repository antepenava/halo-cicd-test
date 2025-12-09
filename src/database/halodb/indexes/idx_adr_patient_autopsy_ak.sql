create index halodb.idx_adr_patient_autopsy_ak on
    halodb.gom_e2br3_d_9_4_r (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"fa8eef0e3c3e4d8a89f80932a5fbbcd6a56e8784","type":"INDEX","name":"IDX_ADR_PATIENT_AUTOPSY_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_PATIENT_AUTOPSY_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_9_4_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
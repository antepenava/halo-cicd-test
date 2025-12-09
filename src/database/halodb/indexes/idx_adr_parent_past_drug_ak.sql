create index halodb.idx_adr_parent_past_drug_ak on
    halodb.gom_e2br3_d_10_8_r (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"bd3d96b0801dee9fc24370e14b2a11fb371dbfe9","type":"INDEX","name":"IDX_ADR_PARENT_PAST_DRUG_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_PARENT_PAST_DRUG_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_D_10_8_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
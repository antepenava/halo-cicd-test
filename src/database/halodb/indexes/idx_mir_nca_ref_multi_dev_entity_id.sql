create index halodb.idx_mir_nca_ref_multi_dev_entity_id on
    halodb.mir_nca_ref_multi_dev (
        entity_id
    );


-- sqlcl_snapshot {"hash":"35793a31f22c2ce863c1ba6fd7c32be4ae4d399c","type":"INDEX","name":"IDX_MIR_NCA_REF_MULTI_DEV_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_NCA_REF_MULTI_DEV_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_NCA_REF_MULTI_DEV</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
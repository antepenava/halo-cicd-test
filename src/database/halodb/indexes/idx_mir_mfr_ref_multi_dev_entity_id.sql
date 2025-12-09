create index halodb.idx_mir_mfr_ref_multi_dev_entity_id on
    halodb.mir_mfr_ref_multi_dev (
        entity_id
    );


-- sqlcl_snapshot {"hash":"c4d15f2bba09ddc902af3cd39704f70f95f9762c","type":"INDEX","name":"IDX_MIR_MFR_REF_MULTI_DEV_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_MFR_REF_MULTI_DEV_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_REF_MULTI_DEV</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
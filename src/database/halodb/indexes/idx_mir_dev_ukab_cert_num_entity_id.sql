create index halodb.idx_mir_dev_ukab_cert_num_entity_id on
    halodb.mir_dev_ukab_cert_num (
        entity_id
    );


-- sqlcl_snapshot {"hash":"f1ac34372f467e845398b0dd327b360092da40d8","type":"INDEX","name":"IDX_MIR_DEV_UKAB_CERT_NUM_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_UKAB_CERT_NUM_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_UKAB_CERT_NUM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
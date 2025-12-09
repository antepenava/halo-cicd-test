create index halodb.idx_mir_dev_nb_id_num_entity_id on
    halodb.mir_dev_nb_id_num (
        entity_id
    );


-- sqlcl_snapshot {"hash":"bd1893735b9af6f4d053cd08d3940ad75a942381","type":"INDEX","name":"IDX_MIR_DEV_NB_ID_NUM_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_NB_ID_NUM_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_NB_ID_NUM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
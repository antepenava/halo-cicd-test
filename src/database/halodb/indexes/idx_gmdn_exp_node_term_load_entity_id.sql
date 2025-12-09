create index halodb.idx_gmdn_exp_node_term_load_entity_id on
    halodb.gmdn_exp_node_term_load (
        entity_id
    );


-- sqlcl_snapshot {"hash":"07dbbfd84c72daf5383f87b409325d2316b3acca","type":"INDEX","name":"IDX_GMDN_EXP_NODE_TERM_LOAD_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_EXP_NODE_TERM_LOAD_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_EXP_NODE_TERM_LOAD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
create index halodb.idx_glp_linked_master_id on
    halodb.gom_linked_products (
        linked_master_id
    );


-- sqlcl_snapshot {"hash":"1a122753e533924cebe1b4833c9d43a960603e70","type":"INDEX","name":"IDX_GLP_LINKED_MASTER_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GLP_LINKED_MASTER_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_LINKED_PRODUCTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LINKED_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
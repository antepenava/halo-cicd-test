create index halodb.gom_master_metadata_parent on
    halodb.gom_master_metadata (
        parent_id
    );


-- sqlcl_snapshot {"hash":"d5b567692b7585042cfa02341688ea8d92d4fb4f","type":"INDEX","name":"GOM_MASTER_METADATA_PARENT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_MASTER_METADATA_PARENT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MASTER_METADATA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PARENT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
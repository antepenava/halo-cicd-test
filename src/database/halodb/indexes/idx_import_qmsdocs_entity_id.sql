create index halodb.idx_import_qmsdocs_entity_id on
    halodb.import_qmsdocs (
        entity_id
    );


-- sqlcl_snapshot {"hash":"d2aa405b98b597c5410d8470b92121dff522629e","type":"INDEX","name":"IDX_IMPORT_QMSDOCS_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IMPORT_QMSDOCS_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IMPORT_QMSDOCS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
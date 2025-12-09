create index halodb.idx_gom_doc_temp_entity_id on
    halodb.gom_doc_temp (
        entity_id
    );


-- sqlcl_snapshot {"hash":"e19262a70caf0e8058e8f90f3c5b8e5636384c33","type":"INDEX","name":"IDX_GOM_DOC_TEMP_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DOC_TEMP_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DOC_TEMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
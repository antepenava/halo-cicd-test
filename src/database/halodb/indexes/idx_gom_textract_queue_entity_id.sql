create index halodb.idx_gom_textract_queue_entity_id on
    halodb.gom_textract_queue (
        entity_id
    );


-- sqlcl_snapshot {"hash":"77032fc0733e82a8f08da374118b961b9d610318","type":"INDEX","name":"IDX_GOM_TEXTRACT_QUEUE_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_TEXTRACT_QUEUE_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_TEXTRACT_QUEUE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
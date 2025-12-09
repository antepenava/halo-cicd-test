create index halodb.idx_gom_attachment_entity_id on
    halodb.gom_attachment (
        entity_id
    );


-- sqlcl_snapshot {"hash":"558004a95b11a2dc87f59d3de13b32e1617fe058","type":"INDEX","name":"IDX_GOM_ATTACHMENT_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ATTACHMENT_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ATTACHMENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
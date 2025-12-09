create index halodb.idx_gom_audit_clob_entity_id on
    halodb.gom_audit_clob (
        entity_id
    );


-- sqlcl_snapshot {"hash":"73de73c5cb16e06f0d181e576a3d0cf87aecedfb","type":"INDEX","name":"IDX_GOM_AUDIT_CLOB_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AUDIT_CLOB_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AUDIT_CLOB</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
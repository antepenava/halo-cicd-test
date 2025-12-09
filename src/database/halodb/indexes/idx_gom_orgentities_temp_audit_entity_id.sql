create index halodb.idx_gom_orgentities_temp_audit_entity_id on
    halodb.gom_orgentities_temp_audit (
        entity_id
    );


-- sqlcl_snapshot {"hash":"de0ed4d5fe1e62000502ce7ec89c2f38e343a064","type":"INDEX","name":"IDX_GOM_ORGENTITIES_TEMP_AUDIT_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_ORGENTITIES_TEMP_AUDIT_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITIES_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
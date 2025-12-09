create index halodb.idx_gom_process_crossref_entity_id on
    halodb.gom_process_crossref (
        entity_id
    );


-- sqlcl_snapshot {"hash":"aeea48ed4985759f6e894295b14360501a3b35bf","type":"INDEX","name":"IDX_GOM_PROCESS_CROSSREF_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_CROSSREF_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_CROSSREF</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
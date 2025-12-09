create index halodb.idx_mir_psr_participating_country_entity_id on
    halodb.mir_psr_participating_country (
        entity_id
    );


-- sqlcl_snapshot {"hash":"f54e4c11dce751abca582dd9d6f2e9484c629c8e","type":"INDEX","name":"IDX_MIR_PSR_PARTICIPATING_COUNTRY_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_PSR_PARTICIPATING_COUNTRY_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_PSR_PARTICIPATING_COUNTRY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
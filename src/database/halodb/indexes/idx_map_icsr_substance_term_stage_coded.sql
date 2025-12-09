create index halodb.idx_map_icsr_substance_term_stage_coded on
    halodb.map_icsr_substance_term (
        stage_coded
    );


-- sqlcl_snapshot {"hash":"efc22e672940e0b98fc38c7464090d4ad3570066","type":"INDEX","name":"IDX_MAP_ICSR_SUBSTANCE_TERM_STAGE_CODED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_ICSR_SUBSTANCE_TERM_STAGE_CODED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_ICSR_SUBSTANCE_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STAGE_CODED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
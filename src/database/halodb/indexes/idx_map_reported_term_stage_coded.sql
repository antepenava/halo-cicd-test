create index halodb.idx_map_reported_term_stage_coded on
    halodb.map_reported_term (
        stage_coded
    );


-- sqlcl_snapshot {"hash":"e670b3a45d3d49b6c41ed8a4185a53cb0f8f8eaf","type":"INDEX","name":"IDX_MAP_REPORTED_TERM_STAGE_CODED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_REPORTED_TERM_STAGE_CODED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_REPORTED_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>STAGE_CODED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
create index halodb.idx_map_icsr_substance_term_origin on
    halodb.map_icsr_substance_term (
        origin
    );


-- sqlcl_snapshot {"hash":"7fe4c791d62f9557f904cb70a03ed72881c5af56","type":"INDEX","name":"IDX_MAP_ICSR_SUBSTANCE_TERM_ORIGIN","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MAP_ICSR_SUBSTANCE_TERM_ORIGIN</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MAP_ICSR_SUBSTANCE_TERM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ORIGIN</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
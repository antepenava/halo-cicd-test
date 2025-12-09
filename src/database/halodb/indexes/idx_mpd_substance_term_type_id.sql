create index halodb.idx_mpd_substance_term_type_id on
    halodb.mpd_substance (
        term_type_id
    );


-- sqlcl_snapshot {"hash":"4abb6dc6bb3d50dc414cad5bf1a2e5d0588ce1ff","type":"INDEX","name":"IDX_MPD_SUBSTANCE_TERM_TYPE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_TERM_TYPE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
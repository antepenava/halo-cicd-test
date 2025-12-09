create index halodb.idx_mp_name_pnv on
    halodb.mpd_mp_name (
        name_variation
    );


-- sqlcl_snapshot {"hash":"caa9c2ac84078dc05ba23df577803d90e0fc8cb2","type":"INDEX","name":"IDX_MP_NAME_PNV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MP_NAME_PNV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_NAME</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NAME_VARIATION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
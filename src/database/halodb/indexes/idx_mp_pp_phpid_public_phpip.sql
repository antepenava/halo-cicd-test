create index halodb.idx_mp_pp_phpid_public_phpip on
    halodb.mpd_mp_pp_phpid (
        public_phpid
    );


-- sqlcl_snapshot {"hash":"e426a05a83291182e85acc17568a46921dc22e2b","type":"INDEX","name":"IDX_MP_PP_PHPID_PUBLIC_PHPIP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MP_PP_PHPID_PUBLIC_PHPIP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_PHPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PUBLIC_PHPID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
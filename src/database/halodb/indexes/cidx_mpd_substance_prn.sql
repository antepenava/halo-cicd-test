create index halodb.cidx_mpd_substance_prn on
    halodb.mpd_substance (
        substance_preferred_name
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"05f6adb046a6fc7d68dd36d4b619a626b3bca48d","type":"INDEX","name":"CIDX_MPD_SUBSTANCE_PRN","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_MPD_SUBSTANCE_PRN</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTANCE_PREFERRED_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}
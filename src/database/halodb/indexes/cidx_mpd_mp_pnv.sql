create index halodb.cidx_mpd_mp_pnv on
    halodb.mpd_pi (
        product_name_variation
    )
        indextype is ctxsys.context;


-- sqlcl_snapshot {"hash":"97f1598eb9debd73471d0c1dab7974a36971d5a0","type":"INDEX","name":"CIDX_MPD_MP_PNV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>CIDX_MPD_MP_PNV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_NAME_VARIATION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <DOMAIN_INDEX_PROPERTIES>\n         <INDEXTYPE>\n            <SCHEMA>CTXSYS</SCHEMA>\n            <NAME>CONTEXT</NAME>\n         </INDEXTYPE>\n      </DOMAIN_INDEX_PROPERTIES>\n   </TABLE_INDEX>\n</INDEX>"}
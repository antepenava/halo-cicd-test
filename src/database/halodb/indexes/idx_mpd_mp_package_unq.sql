create unique index halodb.idx_mpd_mp_package_unq on
    halodb.mpd_mp_package (
        mpd_mp_id,
        package_description
    );


-- sqlcl_snapshot {"hash":"ab95180d488cb7fd86ca523d58d18aeb3b1f867b","type":"INDEX","name":"IDX_MPD_MP_PACKAGE_UNQ","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PACKAGE_UNQ</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PACKAGE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_MP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PACKAGE_DESCRIPTION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
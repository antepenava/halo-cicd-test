create index halodb.idx_mpd_substance_mpd_sp_id on
    halodb.mpd_substance (
        mpd_sp_id
    );


-- sqlcl_snapshot {"hash":"48740698dc4d78ed6af4e9052760922d8fe4dcc3","type":"INDEX","name":"IDX_MPD_SUBSTANCE_MPD_SP_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_MPD_SP_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
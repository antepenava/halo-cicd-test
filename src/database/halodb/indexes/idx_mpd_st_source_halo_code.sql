create index halodb.idx_mpd_st_source_halo_code on
    halodb.mpd_st_source (
        halo_code
    );


-- sqlcl_snapshot {"hash":"d2fd7d24e3a5886232c7593ba5101088c7c3c444","type":"INDEX","name":"IDX_MPD_ST_SOURCE_HALO_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_SOURCE_HALO_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_SOURCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
create index halodb.idx_mpd_st_atc_code_desc on
    halodb.mpd_st_atc (
        atc_code_desc
    );


-- sqlcl_snapshot {"hash":"8f9d6186a520c516acbb9cf543e72bc2b7481e9d","type":"INDEX","name":"IDX_MPD_ST_ATC_CODE_DESC","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_ST_ATC_CODE_DESC</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_ST_ATC</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ATC_CODE_DESC</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
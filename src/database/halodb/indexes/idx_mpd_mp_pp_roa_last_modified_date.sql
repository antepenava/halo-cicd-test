create index halodb.idx_mpd_mp_pp_roa_last_modified_date on
    halodb.mpd_mp_pp_roa (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"16015975ea81166cb8f5faee15cb44e5763fedd5","type":"INDEX","name":"IDX_MPD_MP_PP_ROA_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_MP_PP_ROA_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_MP_PP_ROA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
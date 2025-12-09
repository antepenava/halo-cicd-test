create index halodb.idx_mpd_sp_term_type_id on
    halodb.mpd_sp (
        term_type_id
    );


-- sqlcl_snapshot {"hash":"8ca46484dfb5f16b7098e8b726ab41e5d604975a","type":"INDEX","name":"IDX_MPD_SP_TERM_TYPE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_TERM_TYPE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
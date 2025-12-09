create index halodb.idx_mpd_substance_name_variation_type_id on
    halodb.mpd_substance (
        name_variation_type_id
    );


-- sqlcl_snapshot {"hash":"308562a59b2819d15bf02d71c9b6300ab4450ac6","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_VARIATION_TYPE_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_VARIATION_TYPE_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>NAME_VARIATION_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
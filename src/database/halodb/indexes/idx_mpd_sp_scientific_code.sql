create index halodb.idx_mpd_sp_scientific_code on
    halodb.mpd_sp (
        scientific_code
    );


-- sqlcl_snapshot {"hash":"a69b2bec9f6d09ce5f297d41cafdd4ec0ac2e559","type":"INDEX","name":"IDX_MPD_SP_SCIENTIFIC_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_SCIENTIFIC_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SCIENTIFIC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
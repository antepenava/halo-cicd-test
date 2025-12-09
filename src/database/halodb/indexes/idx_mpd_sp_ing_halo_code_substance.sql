create index halodb.idx_mpd_sp_ing_halo_code_substance on
    halodb.mpd_sp_ing (
        halo_code_substance
    );


-- sqlcl_snapshot {"hash":"4526ccc998d75c2e5f70521441e786ab1e497644","type":"INDEX","name":"IDX_MPD_SP_ING_HALO_CODE_SUBSTANCE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_ING_HALO_CODE_SUBSTANCE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_ING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_SUBSTANCE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
create index halodb.idx_mpd_sp_ing_halo_code_sp on
    halodb.mpd_sp_ing (
        halo_code_sp
    );


-- sqlcl_snapshot {"hash":"c4a902ea6024f962ff3ad3ce61ccce99ab53d06a","type":"INDEX","name":"IDX_MPD_SP_ING_HALO_CODE_SP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_ING_HALO_CODE_SP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_ING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HALO_CODE_SP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
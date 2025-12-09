create index halodb.idx_mpd_sci_ing_grp_sci_code on
    halodb.mpd_sci_ing_grp (
        scientific_code
    );


-- sqlcl_snapshot {"hash":"f5d5bca837c970e9283be3c04de23ce61539871e","type":"INDEX","name":"IDX_MPD_SCI_ING_GRP_SCI_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SCI_ING_GRP_SCI_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SCI_ING_GRP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SCIENTIFIC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}
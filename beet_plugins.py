from beet import Context, JsonFile

def copy_mcmeta(ctx: Context):
    ctx.data.mcmeta.text = JsonFile(source_path="./assets/data_pack/pack.mcmeta").text
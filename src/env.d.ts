/** Webpack DefinePlugin 在打包时注入 */
declare const process: {
  env: {
    readonly SUPABASE_ANON_KEY?: string
  }
}

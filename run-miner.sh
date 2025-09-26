#!/bin/bash

# Script to run miner on GPUs 0-0 with miner-bridge
# Each GPU gets a different nonce offset to avoid overlap

echo "🌊 Neptune CUDA Miner - Starting on GPUs 0-0"
echo "👤 Worker ID: 486"
echo "🎮 GPU Model: RTX 4090"
echo "⚙️  Miner Binary: miner_21g"
echo "🔗 Wallet Address: nolgam1cyqsk97nfeulm...hjxzfw4k3v"

# Check if miner and bridge exist
if [ ! -f "./miner_21g" ]; then
    echo "❌ Error: ./miner_21g not found. Please compile first."
    exit 1
fi

if [ ! -f "./miner-bridge" ]; then
    echo "❌ Error: ./miner-bridge not found. Please compile first."
    exit 1
fi

# Function to cleanup on exit
cleanup() {
    echo ""
    echo "🛑 Stopping all miners and bridge..."
    pkill -f "./miner_21g --gpu" 2>/dev/null
    pkill -f "./miner-bridge" 2>/dev/null
    wait
    echo "✅ All miners and bridge stopped"
    exit 0
}

# Set up signal handling
trap cleanup SIGINT SIGTERM

# Start miner-bridge first
echo "🔗 Starting miner-bridge..."
./miner-bridge --guesser-address nolgam1cyqsk97nfeulmum5y4kwwwkfjmet9s8sutk9ke7n5ydeh5kpec5p8gafr9gr8emmkpgxmkr0znja77x5wvysu5yldg2fvpqc2h4lnutcjalzfa4ew7uwvtwr3egvhr5yqs8jksecudj04xfkt062hduxsmmm5yrc8zup0ss7v00epgypy4edzaur77fjhqn0luhajt5qvv8u95jrvrlrpsg3m0z7hcq6evsdlvmgnmjlsh6gek2z2aq94n93m8c88xkqeyyvjr3n43ejl2wnpzqryudtaduurv4ek3jrf3q0t9vzec9ae0mm5yf0c4axjsqsaagxyhrp3hr8ht4ltulhfaskpc44am3nz5n0klavw96g0cys8ag4r0wy4aa33egr4jz2gdz07nzmyhu4673rd25l2dg2rlgsrqydmazmym9mf5747dyksqkmqg7k7q94y68ufpegj05qumtda2xst3p8ck4qdecheru5r9umns0yvn3vnhjvn9w0hy3mxfplhq5095jl67mep27w87jc733r9l0j2700p33z9shgk7fd7f399kfd72dxmyfjfqspxwkapymmrsp6fpxnm854ms3v45naggq6y6n77qgsayspxw6ey4v25t698fll8amm94cmkmjd0matclg7x0zz9k6eyj0rfu7rrtqddp3pey7nwuw8w5npudpaj7auuwpnj6yhfcuxxvgagnyzuna8e2utmnsxrk4n9u35mnadg7hzt396pv45tvstx7akczmrutsgg54a7qhj6wmss8r6k6556cqruapwdd77cp99le9z8v840hzyffr0c7u35pwd3udh43dp4g84746rwf7e98s2drt0ypjtku6zsyxyrmfeqem85apsekt4dqwz3u887cqzfuxwmwxljka9l7w4tk48x50jzaq92rny6d6xyt4xvdm8ha26sg32h73xnahxvdqj9eszgunpxzzspchrav48tjhamrv53ml0s8a32h2q8g6kmzfqztycftmc6c8yjjj44qtskxm4rq6exxlvp26lcckljzy5lkel8vc6ps3ze58ch2x4h7apkv2x2y8vv9qslr4fd8tedjznaulhgnhwmeha7kd79kgftg9k58qujp7h8m8kvyj3jm0ujsll656h6vukds5rywtvtx2jmqandscczaur86ksahq5cmv4ej950cugffz82mkc2qaptgsxacsqta60fj56al8lrexcnk28vk2hnux55ul3d07tqyf357ntukk58w0kf462es3dymf5gguuzs58ccr6her0st67nswlk6rhkeqx2tyje9kmuxxhst34ftexmpkdrxclx7z8asx4rttspclh0xw9l6rume7y486mrqu76aa56h7snk002cpp96lw6p9xw4xvul9tau5rs0ct767733kx4upxrxyj90u75gyg2cwd6evswa40w004a44luv9v2e63pp8xp2k2ylflwglgf3glfh3pasasmq0hlmervq8q29ysg8gnqwdgum05eg920wm9qq0wynsyckr7tery6rahzuwrmhljjht54am60gpuwazqe69q8n53t2mq80w5n4p6wpd8j8f9q3q7ldmlxxy7uv63rqx5nn5kz2m7muskwzkx5gqnaw47q04tsll9tlaqalcdrah3dtpefwcq52ymxx7lnpnvrs35w7r56g6jxva3an2204wunc9ywjxap6kc9y9nj46hgffqszu8lemnhen3m70wh6cznal5520y0r444f7vlg5wjv6j55xgkfd73gdqu6xzr42aw0tlsy9craqtzvm2uyflzfhz6lezayqp8gn6ydh4k6y97zzpdrje4srkntpnff9re38squnmwdyzc7rqqjdfdx3te3t2uxevmfdq4nmkez7zk9chh6rduv9vk3u699epkmyq4qs6e2xrstu5j2xmusmst3zkl4cjtc433dktyal7s6a5k844ry87ueukfwn3g3tamcuu47eyea4c9ek5vgsnuva35r87rwshrzslsyutgmqx70g8u7p3c4s8z6exlgulp7qax5cd7rueeg4fxk7vruakm32g8pahng6njejdn44a4al4e50k2a63a9vx9g65kraluysh887q2quqs35z7dqq0uj30na85c9nuej0hprdted8y2kyxzzd7ygjnpxxjpscqnl683pw7q2ntejvp4tzc5wh0s0f7wgmy5f3f527zgvse4zt57g08j5tgmv9qcnx9a66j9t3twrqvdz2ex96wflx24t46mwuz3jj9p053dd6mkuywzh6yhrcla5pg4grlmq2456g748lk9dmv4km7pxsrtkvvrv8vjgk9rryjnnuj6zv923jw9datw4r2mqas52thcy0zafuykrk92p4c2ek8t28ujyjxvngqgl07m9c5vzxpjanjnukusl2lymac957mfhsc80nhk0e5593jeesmstwkswjn8vd0vuheenmtcqc5f5cwtyhr2vapm6dsqcw0m95a0gqht3kn789y6ums96ljpxsy8fzdlsc2m48thp83rmnzcvlj5ezq85r3v62glg729z03eal4vs2m0h69ukx63w2f08lzawk7h2gjtdnk57qan3se64ry6hwl0urymwtchucka3xa70prz3afm50pnez0ygj2aqrn82lfc65tzx0emdeakjg7dhrcqstlkkatxur52udt3dsr3447p39838y673zzuhl9da8stxs2ye8gf7je3fesy666cjg0833lrgthkvdplag9hnwgukm968g28dzqdkugrargmzr5vp2tfwhjwq60p57kf7ynw0l8zvm39s0xhs24shp9axmc7w69rnwtuu9vdrycge68h3g5a7zyzjqm0ness4cqx9dlmjkryu28j32hqpp92hmxvc60ftsudgmcvugprza0hmnr6wp2wnlsy2fv4wq68g8xl8zzl63we4cgpvml9dtgzujvqwv05r26gxa8xnzdjp63n3s87vpqt48vmeq0amek5hn55s2ep8s83xuezyhzq8qxylp56r45alm673yc8cmaywgvrz5caz7rt6x9ghhjysg3360cjk46vafjxk40a852zsekcjed9w2jev02yepfaew2n036gvn2u4mpjlsyp07tnj2pzjejhk0dyr4e5y3n8puw34hy25d9qz964rscu4rrk8pn44tfkwzvdxefe952q9uww9dmtyqc0tz2h3e4tqadh37nnyxcsz0nrlyl65t2ln8f05k8z90gev44xfrgpzddxcfkcc9922ehqynhp9a6vnfl2le5978cf6djgx5wyxmfflsksm0s0a0pns23yc95aa4tu53j5rn4r2g209av5ja7dvlrv2xhzw8l4d9244ev7mnmee2p3n30huzk3h3fa332wu0kl8yev2w3csc90edw8euxhjxzfw4k3v &
sleep 2  # Give bridge time to start

# Start miners on available GPUs
for gpu_id in {0..0}; do
    # Check if GPU exists
    if nvidia-smi -i $gpu_id &>/dev/null; then
        nonce_offset=$((1458000 + gpu_id * 150))
        echo "🚀 Starting miner on GPU $gpu_id with nonce offset $nonce_offset"
        
        # Start miner (no wallet address needed - handled by bridge)
        ./miner_21g --gpu $gpu_id --nonce-offset $nonce_offset &
        
        sleep 1  # Small delay between starts
    else
        echo "⚠️  GPU $gpu_id not available, skipping"
    fi
done

echo ""
echo "✅ All available miners and bridge started"
echo "💡 Each GPU uses a different nonce offset:"
echo "   GPU 0: nonce offset $((1458000 + 0 * 150))"
echo "🔗 Miner-bridge handling wallet: nolgam1cyqsk97nfeulm...hjxzfw4k3v"
echo ""
echo "Press Ctrl+C to stop all miners and bridge"

# Wait for all background processes
wait
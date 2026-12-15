Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1EB606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hCZUEDVN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fejUXYuM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D7ppJ3Lw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3eBDuucPrt2LvCnSfcknCnu3/a13FIzevvzXwWi9il4=; b=hCZUEDVN8pAjNZckJ6+Wz3oo2A
	jImLiWBv11zL+iGCEYWQw2l5RwFs1QxI0wEiiwNE289cywwK9mHIzCfoACxS/H1w+dHpV21dPxQre
	YaChCTqkRW3db5T6ss1gttLDKL2dEvWbHQJezJ6MTJTGc0+96c12bDDrk9Ypa+Vs5HF6ZyTavwnOB
	yk3B05QEYQz+jjMsdBSsg8g8GKbrMDasHEFAGZiqFs1RkWyFvPMmCWn2fJvB6JWpz8KBdaObmxsLS
	n3u3Lzm8ELQtd2CbZLTEgAqVNjK1/VUMymABQyY9bdKtoAO91gr5iaYkAHb72wT28MrU0gNcAx+X2
	ZacWr3OA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXOm-0000000BO7F-3UjU;
	Tue, 15 Dec 2026 18:37:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXOc-0000000BO66-2QQM
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:37:16 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwkD31802199
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:37:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vNfUYaQ+eoP8LJG4Ffh5j3V/
	xV2UoetoiUpaHcHrBvY=; b=fejUXYuMzg8Hik19lKirOCpaBUzuliig/pvoeJfP
	yo1ybnFGKTe9p4YpSck2g/LF9bxoqqWk4da9F5bpL/c9vUVO/uMFQQw9Oogli8ha
	XIkWZbY6fRfD700aSrX2zz/UYKkMbV3RyOERuSeyouqnjdI9Fw97Ts/yc1TxYe/K
	NLU3VhksjmMGhjA3HKkxxCMXibKWrX4uwWXCrWT8jlJnzJzBDy+6KBnACgp7yY1O
	FV5kL0ZJKg3I1LZcPlDpD9bUvhbR2rZK/TeRC+wsXk9J+sjvLMDfI4Zvo0QMrn9s
	5PgqwWVQ5DXqIjWkohDsgQ6zMhlyuwOBIWqqHXamxWv/rQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf4aq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:37:05 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eda8eedfeso14057831cf.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359825; x=1797964625; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=D7ppJ3Lwg1CljcmACf8V+rWo7Fe5dN8ez12kabmQ8FuvHCVT5vgXrlMr81rbzktwxx
         Ozr2dMKwLymEGiC8QtNqifOSKcOxYeOozrLJvQWi6BV5GjzCKxpJbzW85fCU2c4c7gT1
         BptdCwYaa1XbmRC1nQ2+BPuZ7vvJ6Kyj1arJr36lHQjOaL85E1OXR33RfikCp1TLNnWl
         weTbuJvh5OUPn49KKA8HHMeHlb2vfUYqmDpgnieq/XAxGnMRRcKSw8mhR/MIlqr5+G1R
         1BFfJqh5oZ9VdstSYTVNfhKbCqiLcE7Nw/TRLhw3YDheN/tQIU26ioX/8MTeQsUZCGC6
         aWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359825; x=1797964625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=QS5/ush3rtf2FlZSSkt3ngqg9HU0X5q0Iq/1CBAD534Yw+nJbz3zdnTEYL1wfHTm6U
         KLsFrMf3SeN/Kh0s2wcXwyL74PjE5fg9aEuDnLkom3vwKvRkDLoM1QPfN5qSj7Ri2l9N
         +r+gPrCmen9a3zcdIW3wcrAAbSc/27EnCVcU0iW4Wkbv+CgcC34o4QqqS1QHJDZCKVhU
         W/dGMdn0qE1bZ8sgg14yHYGfbNA+8VUfJxGF7H2HhvJ6VtOa8rDO5J/mPvrwSTLejYeD
         GIbdcBj2jWFNqU8P2RJyFab3S7J9x/pKzSXxacxF4+xTh7Y4DXg1CuFbd2D3H7EvQ/cd
         wBdw==
X-Forwarded-Encrypted: i=1; AL+hErHwIlGIK2kOgwVGzDrUwto9yKnuOrPIh8218aBUaSS5lrJhM+6gZtPjEzmDProU9rpax2mf3R+itOI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEeh/DsTSXHEnPz98CiSAOotl5JcZxtvhmWGQfNeU/wkpERB3cH
	snwSr6DTxmrdXukKvX9YD0hmBRJrzPoMA+UCAKyGwEfAUf0BYW0ce6qp11t2FezrDPzhQPc6Gfa
	GYetHf/c1SsYV2U3EcwmQPNqTJNIQDv2Gs91GMALH6GOITpuFJGFKLFFFpGC2ISTUFkuH
X-Gm-Gg: AZFdTZdSC3j1fYynopc97RNmxF3lfyMUCWxyMynOiwvRPPqqvHPODDHffgLtyCx2OVO
	U1ZjNx8oq9vRlSc0j/5oC1ywPbEC/RjA5tToG6FcezncDH4wJcXcIFF9wVhhCTac+h0f8JWE6x8
	yC/rJTRTBZavqCbJY1grStz6aRN/b4VbebBkXbuXLAdeHqnDHsydtkssnJKLG+VIZvV3rJxoFjt
	L1gywuH8qSjVLUb8HJC/JKIsXE1rLifLnUDLLZ4gbk9taNee3nLyz5vNreHFKxUe6f8DnttxDP2
	sBRZe3RI5nbKKYa08RsAL5e7KF1sV37/FSSNxRX6IgxgibFYbUfB4c0Ab9ikrr/92TeOE++Uj2l
	9M8TUOE7t7TSpkStvFIeVWuBBvb2XGqPxnn8BaqkjdKN0aA7Tx/ZZLAWcJVBe92gOrvzQCZhRpN
	naFvQvrsGPkLmIxFg8bIzhN1IRX7KJmFNQO4gsQJ3HCz8RrrHpRTswC54ZO8zUzvoyk07aLkDF
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4056141cf.39.1797359824628;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4055661cf.39.1797359824157;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da84191asm6753021fa.26.2026.12.15.10.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:02 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 05/10] usb: chipidea: msm: support the HSIC asynchronous
 wakeup interrupt
Message-ID: <owbhv7vtgskl7awsawgseemppfuttyvogcbcpirumf2vyjbb2y@mrvb6qa4bw2y>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-5-e5f93ea76ffa@oss.qualcomm.com>
 <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2188d1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=XR5CHqxU8HvLsaBWe4oA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: uA17SOmJCxm6A2GipQN49rksqf_ifuo8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXzc2TWk2MfIhh
 yL/WnvCxjoidQOqNGwoANaRsWpEfU/DghuBbudz6leT8uSH7QbeXHFErkPLB0qCnj91Mu7aIsSM
 /E7Z4smtNe8MS1BbAqzaIAJk/B/rGJ60cR4LA2br5DWLsdRYvVaTmfpJQfzeU3pOe9pGmxubOqe
 8FaK39FJaK+MODcpZpura71kxA+Gn7Rt9nERfV5R95vMUXAB5yck4mLmkDJ7pOCtXC3sqhXQY+m
 ZNRlDQ2AHMx3Kbwqk4DO1OQSxJc0LYfuRiSzAnF9hDVHHm6C629zzyGet48Fnh4bnRHzFW9cBm5
 YLwvliVHYYUUozdBhBZTZWyIb8dnP8YCTHmsgvyA8adpQtkeh/+ImUmh1KTpa5s9mQLfknWn/x2
 YChCwAQpGbZAcY0bcEqj37aW1U+jRowQRh3XVAOdpucWcKk0RBU1aibKxqeAAZWj6VZEPuGPIL4
 4UjcreQE8gNSxS8RpCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX9amKBW57per2
 ZZpyuJruhY1dDyR915FgEHJQG9I43rSWjamCz7UThMAXpsRBqBo4Np7tb3zVewWaWJ2c3lWcjjo
 IAr35NrH64jv7RGm9hIQAXQmUj7mpOg=
X-Proofpoint-ORIG-GUID: uA17SOmJCxm6A2GipQN49rksqf_ifuo8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_103713_573045_69F99777 
X-CRM114-Status: GOOD (  33.77  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Aug 18, 2026 at 11:33:07PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:09, Dmitry Baryshkov wrote:
> > The HSIC instances of the chipidea controller runtime-suspend with
> > their clocks gated whenever the bus is empty. HSIC has no VBUS-style
> > connect detection: a device (such as an onboard hub coming out of
> > reset) signals a single connect event, and if the controller is
> > suspended at that moment the connect is never noticed and the device
> > never enumerates.
> > 
> > The hardware provides an asynchronous wakeup interrupt that fires on
> > HSIC bus activity while the controller is in low power mode. Pick it
> > up as an optional second interrupt and attach it as a dedicated wake
> > irq of the core device, so the PM core arms it over runtime suspend
> > and resumes the controller when the bus reports activity.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 3ab3daa78e34..e28ea87f9898 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -4,6 +4,7 @@
> >  #include <linux/module.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_runtime.h>
> > +#include <linux/pm_wakeirq.h>
> >  #include <linux/usb/chipidea.h>
> >  #include <linux/clk.h>
> >  #include <linux/reset.h>
> > @@ -173,6 +174,7 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  {
> >  	struct ci_hdrc_msm *ci;
> >  	struct platform_device *plat_ci;
> > +	int wake_irq;
> >  	struct clk *clk;
> >  	struct reset_control *reset;
> >  	int ret;
> > @@ -261,6 +263,19 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  
> >  	ci->ci = plat_ci;
> >  
> > +	/*
> > +	 * The optional second interrupt is the asynchronous wakeup interrupt
> > +	 * of the HSIC instances: without it a bus connect arriving while the
> > +	 * runtime-suspended controller has its clocks gated is never seen.
> > +	 */
> > +	wake_irq = platform_get_irq_optional(pdev, 1);
> 
> You may need to consider error case:
> 
> https://lore.kernel.org/all/20260807065619.30604-1-phucduc.bui@gmail.com/
> 
> > +	if (wake_irq > 0) {
> > +		device_init_wakeup(&plat_ci->dev, true);
> 
> USB wakeup may NOT the same with system wakeup, the user may don't want
> USB event wake system up from suspend. You may consider the solution at:
> see data->wakeup_irq at drivers/usb/chipidea/ci_hdrc_imx.c. 

Sorry for the long delay. I'm dropping this patch from v2. The wakeup
interrupt will come later together with the runtime PM.


-- 
With best wishes
Dmitry

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

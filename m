Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D485E606A33C
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 20:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TUxmau5u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y6bHPxrF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkGN61ro
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aPj2PB8scEu9L0ZWpkgrzmLAVFF+5j5S+E+RvygO9a0=; b=TUxmau5ud7f37CX08i7SjSuND8
	jUJbDnm66ZsIkNpu4k1XDzFVBPza8lL9JaQUGXyF2tZdXdniJ/m3i1GHFe82V0DWB0rkQapp9khNB
	VOVV/SFPBHrmsE36TKs41msCd+eEN56qbEya7eq3mOwJ7fryJx9KOuyQoI/6xCXyF0qI0X7ph88H7
	4Gf0HvfhbkyoEKCwWE1jXvM2LBT5s1byjX2+ytrYiBNWO0z9XIyWTvk6XgbJaqiupunkxoaieEt4x
	aWCYAYJL2gfwBYKTV8tNu/hzoP0ioKohZ7+h6YzgzOiZH/tRVMC15AbsvCyNy3PL7wbNc7QK77hsv
	Dgt5g0Gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafZO-00000007GGc-2VF4;
	Mon, 07 Dec 2026 20:44:22 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafZL-00000007GFc-20mR
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 20:44:20 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWHN4472583
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 20:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=m9GExJE+NUsffVkpIWgBDvbE
	BNqTWrFJv/+d5r1sPAs=; b=Y6bHPxrF8sQvjXr8WXEw3y7OV1v/0udcw/rml2LZ
	4qo7rE1ADjoUBS2PbCEGupVL/gn2cpfOo7rPP9MuqhShUVpQ3yt46RApNHRL7Ygs
	45hNUu+WzEN/CU1fU8hVLxRC0aUixgoHAoh9Ww/oE47H8Ga0yJJBdU7GsTGDTkby
	c6ulpFvU6e4nMGQqHLNoo4qN0D4+H62PW/4GotLqFm1AukQQ5fbAo/6xY6lpevAZ
	5RP6nGC+XsvJCjfT1KUIYck4A1wWCygKRk6v+xdlEkRC8un/PG3N2zyKaU/P0qvv
	4TB8eYY6fRa/JSn+7itelsLDysNEdx3AGfPR7SqiAmeMnA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh2k32-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 20:44:18 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so10740444c88.1
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 12:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796676257; x=1797281057; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m9GExJE+NUsffVkpIWgBDvbEBNqTWrFJv/+d5r1sPAs=;
        b=CkGN61roKEKdXOddDbyjuoQ2pxhGjuRYfKovPq8oYHeCgZUlKcX3qyqRu4edZ7jfu8
         ukEi2RSaVIAHpZf3wRnkGshQE9IyHYHvyCB27ldYW/M60jBGm1uvDGeNDw0q07rSyTvB
         vVSUpfXiyEVVu72Gf0K001O5hW06R6uy1g7e1gMIf/Wlli2FzEPqq1SBpYtBvnzQb266
         c0nbTaWt8jdbIKrrPwVhfuomZi3VdynYFGD/1dyWdlWWUEXh7szwRhy5arD5h+lnIM1k
         axTZisMFQEE83QZtasx8U+HKyMAHzF5qG+rRMqI2M9qS4mhGl2ja30XEWd0CGpvp/jXi
         R1yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676257; x=1797281057;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9GExJE+NUsffVkpIWgBDvbEBNqTWrFJv/+d5r1sPAs=;
        b=Ddj3lrJGvl4N/QjzXBXUts2JbyjL+wh4Fh4a/0E8D7/6FF9EqfoFtPdDRezxYc9qCi
         m5JQRGvSpmbI9FMHdk6Hz20wjLFZyay4rwyXRuaY2D92LjK1LfswQVvg0+tEMyHeKg6O
         uQrbLE384x7yp++gaC6yPbJfQ4VJcTZg/1ZWsgXnqBJ6ovZEiRL3CE5WiOh/y9ih70+d
         aaEF6wwjjWddbPTge2GkY/ult+zQe/9gSb5jFDX8q0xceaZUB59T8bedjSM/FplcpWdY
         nHUrzoyr20o/TOyNw2Tw1LtlctrRbK+ki3zvCv5sg2WHAX7KSODhKLgYgSTaIUmqFthd
         LJwg==
X-Forwarded-Encrypted: i=1; AL+hErHfnN7e8w+pYSJqAG1r/mEO/VKJjGQQbyedL96qN6gumT/Hx0fBEE5AO8ttJhPyHSKbCeQMqqXWRKY=@lists.infradead.org
X-Gm-Message-State: APuU4Z9L6aX4FzryqGFkYAzmIIL8p0RSRrmQaOtVrJSxi9/dEwI6CH0l
	dPlh1DaXcjcOawCM+WlvT2nIv1hhC/7NP4h68eGKZLh+d/ZyZqMfx3zIYu6Zn7XTXw9H86RmZjC
	VMtKQqFjdC+PPEyqQ4hX+8Jpo5ACRIbPxT5Q5fi9CNOvEsifjd77BWuxguUJOwv6ydHiZ
X-Gm-Gg: AZFdTZfpLhtWI8LXVEj+03kLKpxfG8QSgTNDqWAVIR9bibhXvJUzWdtM8NuVkp+SEqp
	2BlZL7HX83cocHXFLNc6+HLHTrPlj/PIrBdxvu07XUu4Vo5sGf4haeNcgCO2Q4RhfkiOovlUhsF
	hK0BlCeJ8fb9H9iS0pzFc1nSFNag2sc+LV8TEdxtwIWA13F8RcI4VhILEpz/h6SeWgbJAC4Hhvb
	zdL7+0YrdSBr/RFEt5yJ0lgvDGLyUZd6d1qvkFQ5VGAhu1X/vuVDZZL1I12OOkrXcxrFXxAsSFR
	QX450voHIPHHHQ74R+2ArTFfLp7PZrFGVSE0W1EJCGjgDXGWdFVi9A6htfRVqXaVAAb/9+Blrk1
	gh4a8oXymP231a4AbyaXBx5ykAND0EQbcZX7HZThYaD1gb2DDlBqr9bL1hZ1mZK0+/nR3/8TaeB
	wxJE4lS5hs55c=
X-Received: by 2002:a05:7023:e62:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d70e0832mr12307280c88.14.1796676257337;
        Mon, 07 Dec 2026 12:44:17 -0800 (PST)
X-Received: by 2002:a05:7023:e62:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d70e0832mr12307211c88.14.1796676256675;
        Mon, 07 Dec 2026 12:44:16 -0800 (PST)
Received: from 20e739389ce0 (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5f1e40452sm3292292c88.5.2026.12.07.12.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:44:16 -0800 (PST)
Date: Mon, 7 Dec 2026 20:44:13 +0000
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
To: Christian Cortner <ccortner@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] phy: qcom: edp: update v8 power-on programming
 sequence
Message-ID: <axcanYAcgwA3f6qf@20e739389ce0>
References: <20260622-glymur-edp-phy-v1-0-814b45089ac9@oss.qualcomm.com>
 <20260622-glymur-edp-phy-v1-2-814b45089ac9@oss.qualcomm.com>
 <fc3d0dfc-20cb-4289-a0dd-67ace50d42d8@oss.qualcomm.com>
 <179346367993.44447.8683103034067826560.x2e-share-edp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179346367993.44447.8683103034067826560.x2e-share-edp@gmail.com>
X-Proofpoint-GUID: HxPGQUui8PR0UZ8ITlcI6BFw1d4iSZs4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX5XAmWwBVHQS/
 nOng+e7kIXR5ggWerR3xS9F/pEHKks56PfwIjvVFd/eMJDBx6gSjZiC69+yPatyEMCfkUa+/fpd
 zlkZD+ziEVAsUj4KvrON1sAP340zflA=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b171aa2 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QnEvG_Hq32h-6YS2a7kA:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MiBTYWx0ZWRfX6ZpcMPzRITYP
 eyi6Zc87nmuI9a4vFfvkepeE/10x20pcLZFBmlhsbAvAusge4ceKACTbtFluU1sBOxpyDNdBItV
 O3Ju/L4S8n62VwV28REXLdCpXGAZEIo+rgJTUlcPV7azX/CYzppXz3tIt1EqUtcTgsOz4ngrf8h
 skcBMk8GLiU7FAR0/Zb3xlCUFIraQ4A1LCvE0PERAlFBJiKtD5rPQvl9bgWZuorZ+x9cWCxxdQQ
 4OJh/tCvD/zoInl3Lon0ltjMkmpgGtkyfW8l4SHd9lhS9HUR/D91VfffzhoSggR4gBXqPb7CcM9
 XMs5VjoEyCmPoVCzGj8kAoNay2NYp3HRSI/x3SLSnBq2WcyLwHqooxPmXWmgoofFoBQRvclKFZi
 Ag6ANDEJuKJgH70KQDSjJP2FJI+KUFQ1IqWw5EvkCFIqrpLBIy/MAnIr7PAIMg10pMQ2rPOi1il
 V2dj8YEz+3fusHzCCnA==
X-Proofpoint-ORIG-GUID: HxPGQUui8PR0UZ8ITlcI6BFw1d4iSZs4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070072
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_124419_637736_0FF4397C 
X-CRM114-Status: GOOD (  15.99  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Oct 31, 2026 at 11:24:31AM -0500, Christian Cortner wrote:
> Hi Konrad, Bjorn,
> 

Hi Christian,

> On the Asus Zenbook A16 (glymur, eDP at 5.4 Gbps), this series with
> Konrad's TXn_LDO_CONFIG value (0x91) fell back to 2 lanes on 14 of
> 120 link enables, with bit errors on lanes 1 and 3.
> 
> The firmware ends power-on with five registers set differently:
> 
>   DP_PHY_CFG_1             0x2f -> 0x0f  (the bit 5 Konrad flagged)

Yes, you're right. The documentation confirmed this as well.

>   DP_PHY_TX2_TX3_LANE_CTL  0x05 -> 0x00
>   TXn_RESET_TSYNC_EN       0x0a -> 0x03
>   DP_PHY_TSYNC_OVRD        0x3e -> 0x10
>   DP_PHY_CFG after DCC     0x09 -> 0x19

You're suggested values matches the initially written values, but both
documentation and Windows driver supports the values in the patch.

> 
> Writing the firmware values at the end of power-on, all 120 enables
> over two boots trained 4 lanes cleanly, and 10 of 10 resumes. Which
> register matters is not known. Happy to test a revision.
> 

I posted v2 at [1], with the four latter registers unchanged. There are
a few other changes that would affect the link stability (in particular
the voltage swing settings).

I appreciate your validation and suggestions, this is quite valuable.
If the issues persist in v2, I'll revisit those settings! Please let me
know.

[1] https://lore.kernel.org/linux-arm-msm/20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com/

Thanks,
Bjorn

> Christian

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1154606A31F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 08:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jotWAEKk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IDu8KrVp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQU98tZO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DkEeNzbdGdLuAjyJGzEVlFHF4ZPYbktoqvWPU9jObKQ=; b=jotWAEKkQj2m8PRFbFV0DVSdEp
	mhInll2i+0+qMvaBm9Yc5bWJgl6upfWH+bRSarGdDloeGfz8Cr3B1HeXAPi2cIqqshfpddNzSQlNe
	JdrRh/mR644xFFjzCnU+Jh32fDzXG9n4iEndCpJYe8rfRAhzZGouW3anhhDjRCTRrHLafp0WWc5Vl
	EbkvV1HVkuJdBxmg35e74xmkJu2ic11ZZeHDKFaIhxoxIJIyYG9yVm4zNvWE59F6QqLDNQkox8PtC
	4N1XEjPCm/OP/vhkDEXnY80UygBIzMNH44S7B54C64wbm5iN/Je7q84kRtwlIrUk3/8VHQYDWTLuf
	Dy7ji/9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTgm-00000004sEE-1qQ8;
	Mon, 07 Dec 2026 08:03:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaTgj-00000004sDf-48id
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 08:03:11 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kRII333851
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 08:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=; b=IDu8KrVpLMpGa9zn
	T9QnGwqbYwFzrcHJX18p3VM/ZDGx9/dcste7YQBsyaGbT7IjF/GgwtEWrC6S5Swh
	woEhw/y1CswkjV0qJLQ22babG1Q56hoEdfnGOm0flBY/2WSII1RdVWlQceVuczun
	usy+iHSKksbdQU2x+lJV8M9NcFchctXEyfrmAh38hmgrOgvuJ9VwXsH6oWYYZ0ck
	/YRMT0nVoePgSYxUErULVEXQWzfzoaAoKw+bcKeJh4cfJwtkODcqwDrJZ7oI4nG0
	bZef9lqyFMgn4QHsYoqj2cMgqbqvmz2B2lTtCG3O04v8RbmioMMCzeUpjCzMO/Ns
	DmLjlw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gfcq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 08:03:08 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso2027329a91.0
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 00:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630588; x=1797235388; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
        b=BQU98tZOE0QT08Tgnqkl0uNH66sw3JG8tF6wPS/Dnknn/602i4dU7wudW/kr5isQt8
         RpnESwtDJytHStp4vmEgNIykObJMDzr2p8zLbQ3cf/wGH3RjG5XaL6a2jSoSKwz2Fwxo
         Vdq+ZylCD4lw+JYWNVr3Yvy+FaCtTL1dVxE3xZTPYed54DY7R5VDosDoPz+dRPohl2PA
         pGlfaOmeOdYa8c8/eEh9CQVOOza/kYA5EgjBB3NLFWzXNkfql5PFf60vQd2mdRsBIb/D
         YU//0w7OYnvVXRyIvoMhSYinwTnBdio4L2fsrzc7bSHMknlg1U72DZcvcmJ8Sk8/ASj2
         O7/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630588; x=1797235388;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1BMzezZ1VDboC71jZHWodjijCSh27jA7zHdW4LW0Uc=;
        b=ka7yigzzbxw2ylv1JICbWRVq8uN121T4TeuZYPlp4xQd7ao+Ap6hyfnhdeKw5fmmll
         uTqOzCUq8UCdh9ZMTmf/+OBObiF1CkiW58u2++0dU8O0XwmhV++RZOSJwQ6RjXEHw4LG
         lR7BtKzh/caTSFAluYwPQJykHmg6NWqD/7cP8r50+cpFs8vVuObvnE+Qf6JOa6vg872k
         DNZPc3JjfkQroyNbdx4SHA0JyzsGd/cMrRxbHzxbETKzMEKwLwSPzQRh/OM+TTwJJLpv
         2olhtvU5QuWTUlDpLYERgxUFio8X3aN+z3AtsYHVJcAY0rKkW3pvMJU7WMKorG8HJBu5
         zSMQ==
X-Forwarded-Encrypted: i=1; AL+hErH/kv4uOnz8FxKwdqFI0LdGJMQppzRsJAKUAkkbUPMYSiinqei5v8RmaGRt0rSzBLkQTe1MUVQFoaw=@lists.infradead.org
X-Gm-Message-State: AB4q+uFROTAlbjSRy1UcF1X1ontlaCjUMnwRDe/6VHCQKSSiBAHAwVbI
	Zn2G+KXIz0zuCr1eHvhwS1UOjPMDfXZygXqWs0fciif4kPckuztw1FSi2tyNPsScSU1dcf2CLXD
	fTqTkpkcsRoaRt19BgFHD7JCTHtaLNgKGh2WcSKKBAj1MF8teJ7BQiNUvP2o1eTkxixBb
X-Gm-Gg: AZFdTZcNiJU+gbESaevTnq60KG2alg44ng5h70ekTNt8dqFDwkAO8FFukoLi77+bpmY
	IjRPthZf/9J59sbmSCtP6kCIQkem1PWSwt7V09xY419wMAz8cuBNXPlP+Vv+SVx0XikzlChADF6
	2/eqLK7vttEzmPyz6WkRx1EBG4hnQuG2/03BhltQTPmoYRT5gyxaYNeEXBDuVckAmTKCXs4Q8dL
	/3hE8tqAPfGChEMSukl6h59HLfuOxgM0OAoHcMk+vXOt9GvJ6yfSbRvOzYpvLxw63PO0bWN50mY
	jEyx4x1ns83ISNg3VenhUXARHsdWTDNIJ0rxkyu8eJ9G1R/vjS94ueL/VPIK5QiBJlVCh6Su89j
	XCgQ0GPaGM9+5oycC7WXu3GBQdfnXTCRYbyvJgJTajzmmgAoTlw3t0d4iLBBciCPRSrq8fEGSKQ
	b362hTbL5TRZelR4EiB+ZozoBAp5gKEQbRfw==
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b5e067ebfamr8873799a91.36.1796630587772;
        Mon, 07 Dec 2026 00:03:07 -0800 (PST)
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b5e067ebfamr8873781a91.36.1796630587221;
        Mon, 07 Dec 2026 00:03:07 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm21764002a91.15.2026.12.07.00.03.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:03:06 -0800 (PST)
Message-ID: <36af6e5e-05c8-4d4b-a605-4f24e0b44326@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:03:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253335@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253335@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXzU+V1Cexa9tO
 fT7ycFiFq5GyexAXvfxEYxNCUolLk4WfmDYn5nVysMbw16KhbuRT1A3p+Bubddfr5twvAuePw7a
 PbCfLYoQ6P9V2vuAc2Bn3XD+kcxvziTqWuGpYyuyEkjoN/gRXgWQBeFM2pWiglRIBNRwSp+XPaH
 TXfpFbItRBft5PzxscV85gSBlG2WBK+B/yrllwVQAMK25hYHF1mQ4TpyZo/YzBvrCAF6ZMpiw+s
 weLU5NpGzNVLfSCpmGZUuzo1QXCabqykqvj3ExuB0ILC5Pbl3p82E67YJ700FUCoUvmlyirusSF
 Yy9+7fFyC5CzanUvj3EUxeDdP486t6rNIVME8TIPPpQufM652qpfjn6AnZ+Y8bpovpJ9w7l9dgU
 w5NGzbeC756XPlo3op8uhyp3Q4cuLm0P9tosC0PObSGr6Yj3rZzgUWU5HRZ2BafPDYLictOE0WN
 rX2pdOlJw3c+FiSN1BQ==
X-Proofpoint-ORIG-GUID: vkHsYzkoekjuUwuSpNjQzAHC5mb82UEt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXyW88j8kjxksW
 +lNt4HpHNze3n5oLfGbOmn54/gTFw76JCh5nqXHT4XfDZMDbu8LIWUOGkgAcjCQ1J+C3/pqrG3Y
 4Hun/h4sHlBW4Uk7/3Haq4fccFHRLY4=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16683c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EgrYWVfEfLk4fcDcKN0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: vkHsYzkoekjuUwuSpNjQzAHC5mb82UEt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_000310_166242_05CC6B15 
X-CRM114-Status: UNSURE (   7.77  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 06:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: display/msm: non-canonical property order in HDMI
>   binding

ack

> - [Low] dt-bindings: display/msm: incomplete HDMI graph and style issues
>   in example

ack

> - [Low] dt-bindings: display/msm: commit message omits HDMI PHY and
>   OPP/PD changes

PHY is not part of TX.


Best regards,
Krzysztof

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

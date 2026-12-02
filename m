Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746AB606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 07:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sa+Weu61;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfWbIhUf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HIQTt7cC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uIxJSRs0FS4PYxgO0/x4hSmcrJ9eJ0fB0sgMHCyk4vk=; b=Sa+Weu61jA1F1dAlFMCAXL+RxE
	N9s0KkUMgd/YlHnpzlNyiD9e4W3MHeXGY5fBMuNrAJf/OJtDkbwKz0oBBX2/0BTXNCcnIooCygu5u
	Y4A2uW4YfDMYTbyPk+SkWp9MMX/sl+2fwelGBwC/cpqEd6gZjuB6bwFNtNR8R0GAJIhbR3qPZlO8K
	In00+WWZz6tNDsT1+l5bl0A5rjrxdmYUw9FAf3ih9Om02xiBv6S/9J/8hPsrtTuhc5/osGCMF/4tk
	AK1Ud6ODcheUTDHPAcFlHcQfKJyhr7/ns6ocmjlwl571JP8R3Ndijgjoqp7Q5NOndWrSo/zSUceOO
	MO4AxOGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeoc-0000000AWAd-0miY;
	Wed, 02 Dec 2026 07:31:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeoX-0000000AW90-3PGp
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 07:31:44 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCo11566387
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 07:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=; b=MfWbIhUfFm31MO4d
	/wiKjRJOHaxElCckqiweg64gLgpVmWiRRz2dX5geUvRrZHGg9NAXe1editLl6wen
	ts73iVRQMgw3nWAabz7opuAOqmKUO5fYRNaD+rUVkg7+CPydSEIBaW13T9uUtv4x
	aIlOMmg69jv0P86Fv1l6OXn1BK90EF4AU0re0n9sqwZyCFXVaLWfHZonIWRo01uK
	VnnAm2QXYcI5IfVxPwF+65TI7DoQRTWw3i6Am3d3+4GTj6tDcQyjEmSCZnbHWhyO
	KQgF00dvq+uMT5XXl9ztwEBmLOT0rDVeL+XhUFFjJ6Ykuq9MzkqfsKsYFDF6OePn
	tBujKA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8aacf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 07:31:40 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso10896344a91.2
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 23:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196699; x=1796801499; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=HIQTt7cCeDU+eerlDGptVVOPb3NPEzti5EqL/deniunZ+1T033udM1naxnDP0940Wo
         rJ4s/mZSezWgcTQT/jvrvQ/XFhZv8RD9LQDMB+5goPsRWbU2Ni4tl0oNyblGbX5JRYw9
         QN1q9BNl8VB4stxpY4ZYxuN1q4V/nwGlhjz4B9/yH3WoCAM4kgk1swi5uFR7/wJU7+6u
         M+7IYMDIQAvILckANxnutc6aBgCvU9/E3ZEvsVmhH91wq7RNsBtZLPyMvMHWN0J4Epyz
         tHMd77KEWSuH1dYxW+i3D2Ew9WNLwFzT8b5HPENw0H840V4GUBaLRdUWk66swyNBaYGc
         NbSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196699; x=1796801499;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48ehkpVtrBMI1jvzBL8a7QP6Knj9V/SLOwPaDKxdj4k=;
        b=hUdKlfmYymTu5LhRG5RW7S03k+RyLsPJ18QYRTPppfv23kxCty8m1JK7pfv27IGKSt
         mnOnU015dHnq3oKXzRppHweWCRTjbZ7dcsc/vl2C8wVU6z5gIPMHMFGModBuSnXA4PsO
         78mPzG7kv+ajN/hVeFnXJGwUb/kCJXuYp8Isj9QQUECmYIOrF9XKANSZTId6529ohlgv
         OqKKsBstWTTw2i8DSoe2ifsGH/bwrKOAEMVD6y/Eone5uo7RyiN5xEL+dLVnlpC/DMeK
         I7arL7uUxCk6OPylyQWu1oAo83CdLyTPQUZjplpceSytavxdekFvX+zYfeawuoO6LRSV
         YWWQ==
X-Forwarded-Encrypted: i=1; AL+hErEAB3E/sYxQqoLZ7JLQOHmK3V5ZW/Jn7IUifhX6ljkIFWPAxsNI2xwYdiHHgyjPmwtYUdPa8JchTgY=@lists.infradead.org
X-Gm-Message-State: APuU4Z/UpN9qeuNb6jB2dlsUXMsssi4by105xEYhwe02rO3fjjClSs0r
	xjQgAR4dIhEqhkOMP1hFKbdY8QQzX1Rh9qfIo7dm9JM7aGiKUEZzIVOMDjPY3T11uNKzYA85saQ
	HoWHsiWZx2ujp0bPTYHmLVYM1MhuJ7CeMOFS+vsJT6qcqiHwPF5qm0fhuSn1XhXyLWd9B
X-Gm-Gg: AZFdTZduvdn1zx2irSo5CQ87ynSeyuDcq6izkz8pSfW/yb+paGyUe/ASR94h/4q0MvW
	R5HCoX8vt1tGww5/Ep2+dlr4AMzVK8vExX/BaRDmB7BFjVGk2oDXtUc3KRw0ItJfALywk5NHQ95
	YS7iA1N+l1FP9mHvAaaKpbCzMtyIgT/rAhzYyXL11QWhk7YgbYHiMNqlfzd2SQB4f2B3W/DcbB1
	2Q3zbVn8Zpd9iooYm8PXiW7qjpv1KOKAAhDrnw3+K3VLCLMmpcKUGnm5j+5PJYnvx53G0mcHxi5
	EH03+7e54CpFUqJ5djNn2LvvlYG/0kMuPtMe+ybYxZ/IK/NgPtRHf0XXaQvgn50kHmcerzAhT/q
	hYbkP66OaB5K9eGN2TMYAAlxn43yzqLUqT8h/K88qIYl4I/9en7J/YD+Gzpm+U4AASryMGYpcXs
	E=
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948076a91.0.1796196699577;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b41c55a4aemr39948037a91.0.1796196699085;
        Tue, 01 Dec 2026 23:31:39 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm64401898a91.10.2026.12.01.23.31.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:31:38 -0800 (PST)
Message-ID: <2b4e34ea-96f3-432e-8296-21410d5cbee2@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:01:29 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/8] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-3-485a08ffdc6f@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX07r4/YKChKMJ
 Bi0FxvRgzp5WFMS4KMisbP2rxgte7gctbEH/vKQKV5iYYOffRR6eEDXPHUJC31USjfnr41GnOJ7
 ceAiylhiCfKpQYGLdWGoeZefNrX0A8E=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fc95c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: A2b51zCyiCZbMiGWgrhBMDDTsqikpgGZ
X-Proofpoint-GUID: A2b51zCyiCZbMiGWgrhBMDDTsqikpgGZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX+/4SinKcfeGw
 El9NZzdQJG9gTEKWeWAj3+b2N5aC1CmrTciiTfbumctMRykVVscb7iR9r+ORbO8f2NBzoMZ9Huh
 XGlG7QDv1lUYDZSjPv6e3W/7A7Dh3dXhSEH30cMS18/pqqEZdF4VgNIGDyWaMKOh1RLZ7+RSYKA
 fl7K1zR5QroB8tpGFNwLzRgb9OXEJ/tooL2zOs3nFXBP4IMpG58Y3+df9TtAAxJF7aT/kpF9SQv
 h/0fP2E3/d44Xm0IP7G2BhWwqJq+Iiydkh3fBbmtrLp6qYnUkFPsIWN0hVNWSrlzO3umRR2a/UM
 6DefMZdlwbRmgY8oP2w1m1umrG72/5FCasjfxMlGt95668jnbRDPq2fxWbbqCu/ec11blRpAm/Z
 CoWUbQHP7ueXEQqVM0hYbbfEvqrcdOpMe/rh001D2RpAF604MSZ7+RzE33WRqgjsdHwsQf7uyGZ
 0CFduVvcC1KAGSajb4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1011
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_233141_968069_3FFE51DF 
X-CRM114-Status: GOOD (  10.98  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-qcs615.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82631606A31F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 03:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WR1kLhJ2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZiTtlwuo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U6RVInX6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bALjEXfusxOWAzjEdWfFaEdoY23bAopIwtcWyQI+WQE=; b=WR1kLhJ2uvhdSNTLWhsWCkipd1
	h+QBqDVWGmVS8Bq8KpTOeCz046tWoHB0YynzTW+AgPhlcqSZ7NPJIvmkJ8tp6MDAB1KsrJZHhtwza
	IHxiN1btoND80hN9qU5xpcVVoE4lAkV2bO1ob1UIcj+r6fVn2vz+NITwa2jiNHnCUsXTglEd4qPo9
	8AReHQQA3Wp7ZwYWFax74fIlQCuaYIRikkFY4owcGT28MXKz4Ui9/R9kZ9zB9A6n2n7yN8B/dcrbc
	T9WmrcMNkG182NM3aadhC1oD3S9MBM7HGAwO3UD6Vkk5nvVX9rtZ/U549gCo3AKrWym24FlMUkiEp
	VBCnQXyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPYi-00000004Y8v-2KGO;
	Mon, 07 Dec 2026 03:38:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPYg-00000004Y8J-0Afv
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 03:38:35 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73Quca1459523
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 03:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8/8KMjOgWQQn0eh3Tl71qs5K
	VhZHLAGoFDPHdiy9+EI=; b=ZiTtlwuoyqBdZLC4OMwvWwoi3ZePHzPtI+kMe51G
	O9MdK5YenA6EISbbMuRJ6M0jiasQFbglGwLey1cQ4W79fMpnCN82n4ULX0QDq8Gf
	BbZCpcfSVMEKH9EJTTjMPXNDDBkxMvKMDpJEcYy4Djeh4yVV7Z0qao4Hvdac2NSi
	6ma9+fHSYVpVypU0ucKuw4Yjidu6kEjL5CpCxUAuE32CkQ79kEgmzEX4zVvwRI/z
	GZ2FluuXXrQbZhrR+u0eCusduiT6nuVcS3EUT6Wb/YiqSfC67+DqqGvNl3OiXJws
	lluT29xtWLISN/1YR21bM2J5C+uznSg9QRlFviPkTN0Bfw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8daqt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 03:38:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so9017385eec.0
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 19:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796614712; x=1797219512; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
        b=U6RVInX6FRvwlyEoG/IAE3S1mhfP6fDoAbanO9s8cixoLZYXba448ZE0go6Qe0/7B5
         8O27k/GziZt8Da3raWGwTv39TirIKYml+gEe9cOMTwbV0m9pZp0ZAwbawcPDypUFbZ4Q
         uOLtcdTP8f4WxVGCZdH8sWbt/VE0d6di5WtAtRc+YUdgaXv9DTy86SN1qyRgS4q6my8R
         m18+PGR6aalHJWj54uZQtgbFHlkE20WebxNaaWzHe9FDBW+YFuo48FEI2kdVALgaCTL1
         g+ZfP4UXAqCOCxlVs3zjuTmVXl/wFC9N3ayztg9WtM5sOZwok+aCCyex6w1tXxdqCg7u
         W4tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614712; x=1797219512;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/8KMjOgWQQn0eh3Tl71qs5KVhZHLAGoFDPHdiy9+EI=;
        b=b9sKtrdKKj6q+OYVJToyQTM+d9Usj5rsjH2z24y5GyMbBXy9Nto2osRrMrqnyh4z2M
         UCMHC+psH2nmflaWRdx5/qDUrCXFqQb1lIL84/7k2tKmqvnO1OUFDsag7eXrPGOVq9Xi
         19QI/E2kj8wtxwyyXmYtSrAr+H9rcwcNhIobFYcyRmJ/DYuh5/UYVcKeuxYLxT5aQNSt
         Y+NKqsC2oKqf7RtUoPAn9GJmUPQoAs3sEf5LAFSLwL7AEl+qYg+7w9VmsHEUI9c991t7
         XBqBPfBBwXytt3oz9ZWj/3lCDzHSK07K5Vhv8Kf6XDgWbnc+AcE1vS0wwdfyRZR4Aywg
         CAAg==
X-Forwarded-Encrypted: i=1; AL+hErHaed2kxrQQyeccDo7z8a8iMq4jtr2WqZugrX1rSplMILaBFCmNYe0NQ9RGkGN5orBfCoE0+mH+rVg=@lists.infradead.org
X-Gm-Message-State: AB4q+uG9xHFQN0ZY3Dv9AEuyzWWqJhNp2QYkq4J7E4SKUHfewa9BZ6Du
	IBMIuM1opCFNzK46ias8KOFPAulA1Z5XHiws8kFYLVEZq2t13heSzLS+zB047YeU5IrmG0Jtuwa
	tlfuHJFxr688o8mum20A0bIyp3T3qs/4m9F0Dp+39cowamHKIQFSsi8YsRJInWazdKGne
X-Gm-Gg: AZFdTZesjEE8cHzQxHPIo6NoPxYeEbGLAK+di40fjdrMYl6GzD8bBnE5xfL8NA3jOLa
	L0TfkuSO4Bw9R0rP+urGOasEjW+HGLzR8gTp3joeLriguF2wlo9txrFhWlaYOHuF5oXELjHLjUO
	p0VT69OtTzn2oFBZ2SGxkl0C5eiTXs4yd6/uEcrRmZLg9uhwqpr5kHCJZpWZaOsFsol5/uab/Ca
	bQMt6X8gzG8z6dtI7snByBAANdvomPF+mocIX7OA1UGIQh433mdh6HvCb4WLawgBdbBDLvkZwJ/
	d9fcNkZ4m4BOTI+HiHu0KkYNgsd6043NqxYAul9np9hjHnOXnnSNvBvcR+GfjSoXz7WsVH/fnfq
	tV44t+L9pPpz188a86wHyBqVyAqui5D/p9TQWrhZDgvWy2NFGj1FIyjGCA6CYjy11/i0jjZ2mQi
	IhIkVEfEwhDFs8soAKgVq5Kg==
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr9399484eec.5.1796614711297;
        Sun, 06 Dec 2026 19:38:31 -0800 (PST)
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr9399454eec.5.1796614710775;
        Sun, 06 Dec 2026 19:38:30 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm40841154eec.14.2026.12.06.19.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:38:30 -0800 (PST)
Date: Sun, 6 Dec 2026 19:38:27 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: joonhoekim <26rote@gmail.com>, prashanth.k@oss.qualcomm.com
Cc: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, heikki.krogerus@linux.intel.com,
        abel.vesa@oss.qualcomm.com, abelvesa@kernel.org,
        wesley.cheng@oss.qualcomm.com, krishna.kurapati@oss.qualcomm.com,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com,
        neil.armstrong@linaro.org, val@packett.cool,
        balaji.kalkonda@oss.qualcomm.com, tvlad744@gmail.com,
        effeffe99@gmail.com, yongxing.mou@oss.qualcomm.com,
        tapas.rana@oss.qualcomm.com, vkoul@kernel.org,
        jack.pham@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] usb: dwc3: qcom: Keep USB 2.0 working in
 DisplayPort-only modes
Message-ID: <axYqM2-CCdKJMysa@hu-petche-lv.qualcomm.com>
References: <20261119124558.1548-1-26rote@gmail.com>
 <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
 <axEmc_IxQd70AERZ@hu-petche-lv.qualcomm.com>
 <20261203123651.1186-1-26rote@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203123651.1186-1-26rote@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX85hP9F9RCUPo
 ZB//iHbhaIFMYJF2DQkltBZ/nOYuduVBWfGHWxZUNU6IfCUKuSReDIU8Ek0+f7n+ztWa/0sp1Ez
 ioLsxPI+shOy0crWQhJJ/D9+K6tim2Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX2zE2WQ1VBB0t
 6bK0RSQ/0ZgKw7bcAGPSkwg1jjRRqBbhMHF41ggpjXesY/qjypIil5bHq7wpu+DQ7yPZZQ3nNUC
 WmoeYJk1gwZVQVpy5/RjvjWYmakfqhA2rR7B1wa2ADP307ZyGpHtUVd94cfXDpxf9tXQRCiA0qC
 lgymga3p7TRpO68A/Rb1WX7e3SL6whZQaVgnvnhvaP2mJj11drSfsfOAPTR0fY8q2yNxgdLNCd+
 OqCcZVEZwvdtMmEyoZKzAbVithSTo7GdVhxBakyGfrY+4KH7zwC6CCoz/3oZOCSIf6uCDygn2d1
 8h0HgrATlYYn/FsgrTaUbJLqksg//45QhuYS11IgYZio/MTUAyWRTbsGu21+gSOo1Fz2u/4fVfz
 DOwRRCv5YKwutGdHEBMbYhG8e0XAuTOF2myHafzs0gwrva9xypk3VejEVbsuyoby2IGG8iKzOzv
 ohC3KdglMh/wSREp3cg==
X-Proofpoint-GUID: Ukn6ci9wm7eLNukiDE2YW8dqSXrNTAgS
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b162a38 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ZBDXDFpPSozQmmMQwUEA:9
 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: Ukn6ci9wm7eLNukiDE2YW8dqSXrNTAgS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070007
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_193834_119319_735C59E4 
X-CRM114-Status: GOOD (  27.98  )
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

On 26-12-03 21:36:50, joonhoekim wrote:
> From: Joonhoe Kim <26rote@gmail.com>
> 
> On Thu, Dec 03, 2026 at 04:21:07PM +0800, Peter Chen wrote:
> > would you accept the notify solution from PHY to Controller? If you
> > accept, do you want to implement by yourself or could accept that we
> > (qcom) implement it?
> 
> Hi Peter,
> 
> Yes, I'm fine with the PHY notifying the controller, and please go
> ahead and implement it on your side. I'll drop this series. The
> Kaanapali DTS patch that adds "mode-switch" to the controller node [1]
> is then not needed either, and the same goes for Tapas Rana's Glymur
> patch [4].
> 
> A few things from testing this series that may save you time:
> 
> - On SM7250 the clock selection in QSCRATCH is lost in system suspend
>   (Filippo's "usb: dwc3: qcom: Restore UTMI PIPE clock on resume" [2]),
>   so the controller has to apply the selection again on resume if the
>   PHY is still in a DP-only mode.
> - Plugging the monitor in during s2idle woke the tablet, and in both
>   tries the new mode arrived after the controller had resumed. I didn't
>   see a switch while the controller was suspended, but I don't know
>   that this order holds everywhere.
> - "phy: qcom: qmp-combo: Leave the USB PCS alone in DP-only mode" [3]
>   (not yet applied) changes how qmp_combo_reconfigure_phy() powers off
>   the USB PCS. qmp_combo_typec_mux_set() calls it, so it is next to
>   where the notifications would go.
> 
> I can test it on the Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with the
> setups from v4: a USB-C monitor with an MST hub and a USB 2.0 hub
> (DisplayPort over four lanes), s2idle with the monitor attached,
> plugging it in during s2idle, and a USB-C hub with DisplayPort and
> USB 3. If you'd like it tested there, Cc me when it's posted.
> 
> [1] https://lore.kernel.org/all/20261112113921.1143-1-26rote@gmail.com/
> [2] https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/
> [3] https://lore.kernel.org/all/20261103135051.1668-1-26rote@gmail.com/
> [4] https://lore.kernel.org/all/20261117113834.925310-1-tapas.rana@oss.qualcomm.com/
> 

Hi Joonhoe,

Thanks for so detail information, let's really helpful.
Prashanth K <prashanth.k@oss.qualcomm.com> from qualcomm will implement it
and send patch set.

-- 

Thanks,
Peter Chen

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

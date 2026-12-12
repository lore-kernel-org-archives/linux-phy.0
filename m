Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5BE606A31A
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 22:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pFhipWwT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8kiEMnx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yQu5A+ws/b+kb3wpgUdLZHK7Z/qJepuVEwOce+nr1LY=; b=pFhipWwTOLGmm0rg94N+QzAGJ/
	J1TeESr6pWL8kYdk3XbXbYzoxV2E7yA1DC6MvSlktT3WVXF4LnWuiqk1EChsE7hx7cxlIqMknLjVa
	9Hwoal7lzKZNIZnuhYz4Tpc4rQnOPMG2box6HSa52K345HK2LfjFzE8nwUwCf0v954U9y9NnR/8s5
	dwMb4nEw8gN7or/K7BeYM6Uv0/e3SKb/U44OqwHm//9dUynIzmbNxY6ih/6pVK8OfCFc6uMg5zqk/
	FF7pVcEWLTAtDkt/VpmTHyVcRmbcWKiXrkHJV3wRYyFbdCLma5mpv2RbCWtLJ5AnKyX3BA4evpZP9
	v3+dcf8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVX3-00000003hfw-01vY;
	Sat, 12 Dec 2026 22:25:33 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcVX0-00000003hfb-0CdA
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 22:25:31 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f03eeda984so11724145ad.2
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 14:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114329; x=1797719129; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXWsWgYFQ6B0wJb3b60SZQNO606Nwm5J3szMiQvs6NA=;
        b=z8kiEMnx7YgLv0Q303i32Ro0fa4XlPrD/RhPqDlxlg1RiRUNTuPqZLdy+eTZDRF/pA
         yD7v4b8BTBkDUPtMY3y0pKCFLzuq/crQw53SDgb71yIP7fQMxUFTAdzgBRAamTP2zKlT
         4/a0wQo1r91yasuEsOtyS6pHoyhfiHZmGJKSilCMk8sqP+VHjWPRyy8lu3hysPyKCKdh
         PJFAo1MxU/D3PpikET/7WHTh4uyzz9QdbQ8k7yV0FyxocsAA6t+JJncjtOPaA7yYKvdP
         VhyeRLlPOr/SvKDoUYWFHLvTvYGhuK0/1rfr8rnCuYkHuaur33Xq4to9kPsMJcFP1Ao7
         W4IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114329; x=1797719129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zXWsWgYFQ6B0wJb3b60SZQNO606Nwm5J3szMiQvs6NA=;
        b=Mpj798VEokif1v/LyWCOd7q2/LHc4Lwcfma5YTNRTOybv0vqd5auGhXa+/ggb33Zpx
         u5YE0tPbV68krMXMVBOBSy9PtrAev6J6FuOZuvBFyoOFQBYdZnCH2dx55+1X/8iU6ptF
         FxL8evfLeI0LiBnl/PiBKQ3gMZ9O6k6jquF2mbK/LFk7T6q9PESpKg8h91MBHDpmy8ib
         zC6/nJ1UZ5TFK524RvcgLcx3X2BLmgLItidSJaCETvMQ/cfPObArpYIDpdF57WMk39O2
         jl3BwTYfgNOfFn3ZRE2SO3/FwnCh/hblVzO5J2t/HL6Xvhj2XtTXJw6SusB0J+Wup42o
         Y9jQ==
X-Forwarded-Encrypted: i=1; AL+hErF0xB6lCS0wy8DFTWziruSkPQn6joyse7Eg6IcU9NZSKC2+UpQVH2dgKiz+oLHR6+wdkEdgOKMgeLE=@lists.infradead.org
X-Gm-Message-State: AB4q+uH207Dla8dtx+jTWEK2gASzgXBmQcg1L71lN2q/nT4UNuuSqS8d
	QAzqEda/kAXZfX9vU1jHUwFC+wordxYK0JsufK4DBio7Byr4r7e6ZmA=
X-Gm-Gg: AZFdTZcOeEDLbblexw/md+q29yMU/jY445VzxgDaw6R8tSLh3QwWEWxPKhAGnyn6TBZ
	TZGaRuEOfJzEDRlosUHOaVvxxEl27/dsQxk1UNArZE9pxt9qcYe9ziWF0fBPW6eHKtBUyidMzf3
	Qd7TTDjo1zsW8DTZoSXKWHjHDG4xRTLze3d6nxumU9UD/j6MwXBxjJeHM0dkOv3zfvSiubIWQbq
	PeOHq84HeT0tRpP0+WcokxMhzaeuojnFuD3k5TkPPOHszksvxZ366lQbTdtZd9zT+7HLJTPBclw
	r1ND2U4uB+9TQC6BmbbR2kktLD4j+4Oqn/W/BKrc3WyDXSNXhUKOTIUMDfjW1gqLflCvAHZ64oY
	hLh4QYQTSMTPQv24aK4FoYI5emCMV2uscY3sDTMY0sN45zCnuuQ9fiVyMkdVfas3n/kIQecCF8d
	khcJ6FKDPw7qSGOO9J+H4D4ApNj3fYaiMXfGn/W4cZ49vlxxgfovrIYLu9VaHtmcKwTGfydI0OZ
	AIyoMUIXeF204j3VZYKV6Cyd66a8d9i3aRNYvt0JwQZM7Goe2yNQIPwS91PZD2Je4QQBuSGlBbA
	MKvjyzTDTwo+Zcy1Tq3dN25go+JYI4vRME0nBA/aauXvCOPLg4GWDTJKJB8Cs19nvDFIyLe2B+d
	dpaFo8A+84RZWhQ==
X-Received: by 2002:a17:90b:570d:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b8e9fd891emr1181360a91.35.1797114328923;
        Sat, 12 Dec 2026 14:25:28 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm9684802a91.9.2026.12.12.14.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:25:27 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: 26rote@gmail.com
Cc: vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	val@packett.cool,
	wesley.cheng@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] phy: qcom: qmp-combo: Leave the USB PCS alone in DP-only mode
Date: Sat, 12 Dec 2026 14:25:22 -0800
Message-ID: <20261212222522.1140055-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261103135051.1668-1-26rote@gmail.com>
References: <20261103135051.1668-1-26rote@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_142530_124919_A2A8476B 
X-CRM114-Status: GOOD (  12.38  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 03, 2026 at 10:50:51PM +0900, Joonhoe Kim wrote:
> On a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with a USB-C monitor
> in pin assignment C, resume from s2idle fails with "phy initialization
> timed-out", the dwc3 resume returns -110 and USB stops working.

I see the same failure on an ASUS Zenbook A16 (UX3607OA, Glymur), and
this patch fixes it. Here the monitor was already unplugged before the
suspend: the mux switch is skipped while the DP PHY is still powered on
("DP PHY is still in use, delaying switch") and nothing retries it, so
the empty port goes into s2idle in DP-only mode.

Test: plug in a 4-lane DP-only monitor, unplug it, s2idle with the port
empty, resume, plug in a USB 3 card reader.

  without the patch: USB on that port dead after resume, 2 of 2
  with the patch:    reader at 5 Gb/s after resume, 3 of 3 (one boot)

With the patch there was no PHY timeout in any of these cycles, neither
on resume nor when the reader was plugged into the port still in DP-only
mode.

This was on v7.4-rc5 with out-of-tree Glymur patches, including others
to this driver and Krishna Kurapati's "usb: dwc3: qcom: Add support to
skip phy management by USB core", with USB wakeup disabled on the
controllers. So dwc3 really exits and re-inits the PHY over s2idle here.

One of the four monitor plugs with the patch left the monitor dark after
link training had succeeded. Replugging it helped. I don't know the
cause and have nothing that points to this patch.

Suspend with the monitor still connected was not tested.

Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)

AI coding assistants helped run these tests and draft this reply; the
results are from the hardware runs.

Thanks,
Burke

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

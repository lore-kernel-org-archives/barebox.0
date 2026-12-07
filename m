Delivery-date: Mon, 07 Dec 2026 13:07:39 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXVL-007IBw-1N
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:07:39 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id E22312020F0
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:07:38 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2oawuEZj;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Lkr5IJ+z;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645259;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=FDBDu38514Y5mJAnG9Yycqf1uBvxYEDoTpjcEjbtPiw=;
	b=Z8e4eVG7IV2TFWVHKRbQ2z6KYPhW0mVz4VO6q5+lvOFsHE9Qe6sfhLmh0Ofg0FBiEMCvAC
	KLrr5Gr0gZ2eicB1htlb7EPEal2G0Lu9ZsUFU6hV+4Gd8ypPNmIso8Hh1b22LTuwg8Seq2
	Fx2S9Ic++8+d9CWcWOq1E2mPWdLF/EBmt9BVLBdf094/ylxhus2QR5ZKYaDICdP3HjX9Un
	xFl8TOOrFUL4qvIkaIhvnVnr6GIM+LVMCaseO7so0NdmvPkzeSwABff+bqVhB6i/jfxBUA
	LWfnuWTWsU7pkwGrVD4TxLF0yxv78Rfys4yElF+wSDDHF5KwGb39oi0SamNDRw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645259; a=rsa-sha256;
	cv=none;
	b=HPiUZ431X5WZ4yTfP2bymOAUlJJBFqGtsHo5+kOGM6mBvWpqs3VlA/jDH98ifdYokzZB8C
	6FOeDWKaEFbS98V/X8ekEU9XXtPpd8vKKy34bD3snipzcTAFiJ4kyAk2utMBpF/wjBPoFV
	lY9u8wvWNayzhg0f4+IMtjS2Jq51qOFNzxY8eU6L7KQ27nOnO1moxfsqeefDlXzhGU2cb4
	ZlHLQfpkmot3yO9l3NH8yz3NctLmOPsy1t15/1j8uOQqbFGb9aJFwQf9Cs9PccOdITisyw
	pBLE10o6mnS4An8CMwLgfj74PXeGNB5XK7zYPMpgiTFStnI4xr/x3/Eq+Zk2Tw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=2oawuEZj;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Lkr5IJ+z;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 198.137.202.133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FDBDu38514Y5mJAnG9Yycqf1uBvxYEDoTpjcEjbtPiw=; b=2oawuEZjnh25z4
	Y+DbYvsfIshJHQUsypx064WCxVFW5NkwyuEoWGRvjCLKckKGZtxQYVb4n7X+Sb72YFRRmiRcp5V3Z
	ZLiRqPfUrMm0fPvi6KsNj5TsEFFDODKqrhXE7n6GsxoMKHzievrq2cFlPLtkmPSQJZtRiHVJ8FgeG
	188LgxlnHuA6lc9sGjzwNRqC+3CJGm0Su/KMGtWNLQFzh0Xfk0BsV2MLzgUTUUfXLRk7644La2ghC
	saNXzbVtaM8nZlsTSFfNO3g4+LsXUK2fq1QPFDoiZEZBzjlfxBawuKv6rRBt8lMWq5A9WAztQXhry
	clmPjur05pNw2uV0N1mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQl-00000005VnI-2gf2;
	Mon, 07 Dec 2026 12:02:55 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQg-00000005VWM-1N7E
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:52 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so19873595e9.0
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644966; x=1797249766; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FDBDu38514Y5mJAnG9Yycqf1uBvxYEDoTpjcEjbtPiw=;
        b=Lkr5IJ+zPhsSBObE3KuTL14sXEtewk2FgBzVtPAXdjqw92efA4w68qMVZVmn/mLu7N
         Iqf8+SQN07MhJBHnqI+z9idV/CjZG8vv80nR1+EddBVEB7Q4y2rK+C3B+DWppkTxzrqo
         7OTgKJCw0GZM068mwGXQknA0AP4OZhUT6H6PIvwhRz2avpaMb5ZvZW6a0Ff1eWZixcsT
         CpgFrtcGNLXJdW8yBUWKXXhk+6BxqozjX6KSslz4PJWt6IMscec2z3GG0k7PV0T1ck7S
         vRKGTwJwOILzz1UVlF2aBYxiPfUyMdVzDWRK0Wf8bCu/MqdjQvWJiy3x0RwaHb5flSHx
         WKGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644966; x=1797249766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FDBDu38514Y5mJAnG9Yycqf1uBvxYEDoTpjcEjbtPiw=;
        b=0azD92pScTZCF5XYZqQ402+HzbXPwdMHpk+EPT0THrjn11LzfOIMp7Bqt1Lxns+c2/
         3qlCaQyUhMck5FsKwfnviO6oQiA3qyohlpGGHbNvLjjLKfgW1ZMkD2CDjehSH9mCu2DO
         wvPNT0UqwTTgzy5AwZhz1/03xxtG4V/jBtuFzT07VJyU3jtLnbfTDnQVUfkJckc1e/L0
         x8rxMevEl5NbkHm7v0oR3/c6ibiZp9wZmSrrY5z5rsV7tVGQ+pJwzWIuhsPDd9utd6Ll
         Za2T1YmJn6ONDYHnjJ0gOFSwXlHCc6dCaAZY1NGBQKmlM8BMG0eHi1zxDXo6nW+OQVis
         nTgA==
X-Gm-Message-State: APuU4Z/feW7MhJmPHpXOMTrV9Q8KOMC++jtmY/SUQ9PwafkWMZil7tsx
	u617txuJIzqGO9WZiy40p/S7yz21PE9vIAUiBEEaZuWp0ZGUxryJyKjva2SnWS1Q
X-Gm-Gg: AZFdTZemqP/Q6yfFLiyud4FmeLz0ET24iRh+KkpKanG+LYDdybCTgvRFkGWMBA+4W5O
	CZdQfWyC7GiN2buHp2W/xhRTrDhlDrx8IdhUX1DWnPFadOBg83yD9jfml0pT8G2zpa+roYe/uLU
	rEwYGoGjHOie8c9T60RlbTt5elV35Wf2Vv1r7NshEheuqUPmTvBFSriP8R3JClxOWY8PrX8GnaY
	yh/lrbrW+hyf2ZmvOv/asFahH/20h05Wdu64VqjQDxskINa8vBmNZkfTh3qVUS5KeltLnRq5S8u
	hVELIsH5hMiStYQ6mYeuSQi5wCL5gqZY1cxcHQp+wyrxSxhSHdYJuWUD33F9Vy3RMyk6k8YSb8y
	ALJQ2iwz+AWTRjSBv3WovSvenBpeJ95GoGZFWs7gNs3JzPo7/r4W4AwzZYRWMDwFDgWXsdlxA9y
	TVkHEJYwej8Hje9xoCIZNBXVRlD6HBS3mDzx5yIAj8HoXpL0os+G1zrISHOH1Q3MJhqpFFSumvK
	xtBtKInd1oYFagqbYC5iQBRUUgKNSpbydEv8YVBZkbiE0GGMqkPSbe54fftKqeP0hcVyr8A56PX
	PzcXmrWRek31YLxb1KbCWrFM1q7DvNEpBA==
X-Received: by 2002:a05:600c:3b19:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bbe1a07a7dmr325285095e9.17.1796644965131;
        Mon, 07 Dec 2026 04:02:45 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:44 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 28/30] usb: provide a stub for of_usb_get_maximum_speed()
Date: Mon,  7 Dec 2026 15:02:03 +0300
Message-ID: <20261207120205.1383217-29-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040250_411401_40ACDE6C 
X-CRM114-Status: UNSURE (   8.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  include/linux/usb/usb.h declares of_usb_get_maximum_speed()
    unconditionally, but the implementation lives in drivers/usb/core/of.c, which
    is only built for CONFIG_USB. A configuration that enables a P [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:32e listed in]
                             [list.dnswl.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	R_SPF_ALLOW(-0.20)[+mx:c];
	RCVD_IN_DNSWL_MED(-0.20)[198.137.202.133:from];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCVD_COUNT_THREE(0.00)[4];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	TO_DN_SOME(0.00)[];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::32e:received];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	MID_RHS_MATCH_FROM(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	ASN(0.00)[asn:7247, ipnet:198.137.202.0/24, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: E22312020F0
X-Rspamd-Server: mx1
X-Stat-Signature: gsb351jng9u76iipumaoezz3okcya16n

include/linux/usb/usb.h declares of_usb_get_maximum_speed()
unconditionally, but the implementation lives in drivers/usb/core/of.c,
which is only built for CONFIG_USB. A configuration that enables a PHY
using the helper without USB itself therefore fails to link:

  ld.lld: error: undefined symbol: of_usb_get_maximum_speed

This is reachable with CONFIG_PHY_ROCKCHIP_USBDP=y and CONFIG_USB unset,
which randconfig produces. Include <linux/usb/of.h> guards its helper the
same way, so do the same here.

Fixes: 9d7d333c33e5 ("usb: imx: implement support for limiting host to full speed")
Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 include/linux/usb/usb.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/linux/usb/usb.h b/include/linux/usb/usb.h
index 867f995d4b..5ac657605f 100644
--- a/include/linux/usb/usb.h
+++ b/include/linux/usb/usb.h
@@ -497,8 +497,16 @@ enum usb_dr_mode {
 	USB_DR_MODE_OTG,
 };
 
+#if IS_ENABLED(CONFIG_USB)
 enum usb_device_speed of_usb_get_maximum_speed(struct device_node *np,
 		const char *propname);
+#else
+static inline enum usb_device_speed
+of_usb_get_maximum_speed(struct device_node *np, const char *propname)
+{
+	return USB_SPEED_UNKNOWN;
+}
+#endif
 
 int usb_register_otg_device(struct device *parent,
 			    int (*set_mode)(void *ctx, enum usb_dr_mode mode), void *ctx);
-- 
2.54.0



